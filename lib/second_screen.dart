import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;
import 'info_page.dart';

class SecondScreen extends StatefulWidget {
  const SecondScreen({super.key});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {
  File? _image;
  String _prediction = '';
  String _description = '';
  bool _loading = false;
  final List<String> _labels = [
    'Penyu Hijau',
    'Penyu Sisik',
    'Penyu Lekang',
    'Bukan Penyu Hijau, Sisik, atau Lekang'
    ];
  Interpreter? _interpreter;

  @override
  void initState() {
    super.initState();
    _loadModel();
  }

  Future<void> _loadModel() async {
    try {
      _interpreter = await Interpreter.fromAsset('assets/models/model_penyu.tflite');
      print('Model loaded successfully');
    } catch (e) {
      print('Error loading model: $e');
    }
  }

  Future<void> _chooseImage(ImageSource source) async {
    final pickedImage = await ImagePicker().pickImage(source: source);

    if (pickedImage != null) {
      setState(() {
        _image = File(pickedImage.path);
        _prediction = '';
        _description = '';
      });
    }
  }

  Future<void> _classifyImage() async {
    if (_image == null) return;

    setState(() {
      _loading = true;
      _prediction = '';
      _description = '';
    });

    try {
      var input = await _preprocessImage(_image!);
      
      if (_interpreter == null) {
        await _loadModel();
        if (_interpreter == null) {
          throw Exception('Model failed to load');
        }
      }
      
      var output = List<double>.filled(4, 0.0).reshape([1, 4]);
      
      _interpreter!.run(input, output);
      
      print('=== MODEL OUTPUT DEBUG ===');
      print('Output array: $output');
      print('Output[0]: ${output[0]}');
      
      var predictionIndex = _getPredictionIndexDynamic(output);
      var prediction = _labels[predictionIndex];
      
      List<double> scores = [];
      for (var item in output[0]) {
        scores.add((item as num).toDouble());
      }
      print('Confidence scores: $scores');
      print('Predicted index: $predictionIndex');
      print('Predicted class: $prediction');
      print('==========================');
      
      setState(() {
        _prediction = prediction;
        _description = getPredictionDescription(_prediction);
        _loading = false;
      });
    } catch (e) {
      print('Error classifying image: $e');
      setState(() {
        _loading = false;
        _prediction = 'Error';
        _description = 'Terjadi kesalahan dalam klasifikasi';
      });
    }
  }

  Future<List<List<List<List<double>>>>> _preprocessImage(File image) async {
    final imageBytes = await image.readAsBytes();
    img.Image? rawImage = img.decodeImage(imageBytes);
    
    if (rawImage == null) {
      throw Exception('Failed to decode image');
    }
    
    if (rawImage.numChannels == 4) {
      rawImage = img.copyCrop(rawImage, x: 0, y: 0, width: rawImage.width, height: rawImage.height);
    }
    
    img.Image resizedImage = img.copyResize(rawImage, width: 224, height: 224);
    
    List<List<List<List<double>>>> input = [
      List.generate(224, (y) =>
        List.generate(224, (x) =>
          List<double>.filled(3, 0.0)
        )
      )
    ];

    for (int y = 0; y < 224; y++) {
      for (int x = 0; x < 224; x++) {
        var pixel = resizedImage.getPixel(x, y);
        
        input[0][y][x][0] = pixel.r / 255.0;
        input[0][y][x][1] = pixel.g / 255.0;
        input[0][y][x][2] = pixel.b / 255.0;
        
      }
    }
    
    return input;
  }

  int _getPredictionIndexDynamic(dynamic output) {
    var firstList = output[0];
    
    List<double> scores = [];
    for (var item in firstList) {
      scores.add((item as num).toDouble());
    }
    
    double maxScore = scores[0];
    int maxIndex = 0;
    
    for (int i = 1; i < scores.length; i++) {
      if (scores[i] > maxScore) {
        maxScore = scores[i];
        maxIndex = i;
      }
    }
    
    return maxIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF006D82),
        title: const Text('Klasifikasi Penyu'),
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: const IconThemeData(
            color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(5.0),
                ),
                child: _image == null
                    ? const Center(
                        child: Text("Please select an image."),
                      )
                    : Image.file(_image!, fit: BoxFit.cover),
              ),
              const SizedBox(height: 20),
              
              // Show prediction results if available
              if (_prediction.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Prediksi: $_prediction',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF006D82),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        _description,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 15),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MyInfoPage(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF006D82),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text(
                          'More Info',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
              
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: () => _chooseImage(ImageSource.camera),
                icon: const Icon(Icons.add_a_photo),
                label: const Text("Open Camera"),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  minimumSize: const Size(200, 60),
                  backgroundColor: const Color(0xFF006D82),
                  foregroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () => _chooseImage(ImageSource.gallery),
                icon: const Icon(Icons.photo),
                label: const Text("Open Gallery"),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  minimumSize: const Size(200, 60),
                  backgroundColor: const Color(0xFF006D82),
                  foregroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _image != null && !_loading
                    ? () async {
                        await _classifyImage();
                      }
                    : null,
                icon: const Icon(Icons.android_outlined),
                label: const Text("Classify"),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  minimumSize: const Size(200, 60),
                  backgroundColor: const Color(0xFF006D82),
                  foregroundColor: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              _loading
                  ? const CircularProgressIndicator()
                  : const SizedBox.shrink()
            ],
          ),
        ),
      ),
    );
  }


  final Map<String, String> _classDescriptions = {
    'Penyu Hijau': 'Penyu Hijau (Chelonia mydas) adalah spesies penyu laut yang dikenal dengan warna hijau pada lemaknya. Mereka adalah herbivora dan memakan terutama lamun dan alga.',
    'Penyu Sisik': 'Penyu Sisik (Hawksbill Turtle) adalah spesies penyu laut yang critically endangered. Mereka dikenal dengan cangkangnya yang indah dan digunakan dalam pembuatan perhiasan.',
    'Penyu Lekang': 'Penyu Lekang (Olive Ridley Turtle) adalah spesies penyu laut yang paling melimpah. Mereka dikenal dengan perilaku bertelur massal yang disebut arribada.',
    'Bukan Penyu Hijau, Sisik, atau Lekang' : 'Gambar ini bukan termasuk dalam kategori Penyu Hijau, Penyu Sisik, atau Penyu Lekang.',
  };

  String getPredictionDescription(String prediction) {
    return _classDescriptions.containsKey(prediction)
        ? _classDescriptions[prediction]!
        : 'Spesies penyu tidak dikenali.';
  }
}