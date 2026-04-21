import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GPA Calculator',
      theme:
          ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue)),
      home: const GpaCalculatorPage(),
    );
  }
}

class GpaCalculatorPage extends StatefulWidget {
  const GpaCalculatorPage({super.key});

  @override
  State<GpaCalculatorPage> createState() => _GpaCalculatorPageState();
}

class _GpaCalculatorPageState extends State<GpaCalculatorPage> {
  final player = AudioPlayer();

  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  final TextEditingController _controller3 = TextEditingController();

  double _gpa = 0.0;
  String _status = '';
  bool _hasResult = false;

  double _getGradePoint(String text) {
    double? mark = double.tryParse(text);
    if (mark == null) return 0.0;

    if (mark >= 80) {
      return 4.00;
    } else if (mark >= 75) {
      return 3.67;
    } else if (mark >= 70) {
      return 3.33;
    } else if (mark >= 65) {
      return 3.00;
    } else if (mark >= 60) {
      return 2.67;
    } else if (mark >= 55) {
      return 2.33;
    } else if (mark >= 50) {
      return 2.00;
    } else if (mark >= 45) {
      return 1.67;
    } else if (mark >= 40) {
      return 1.33;
    } else if (mark >= 35) {
      return 1.00;
    } else {
      return 0.0;
    }
  }

  // PROCESS: Convert GPA to status
  String _getStatus(double gpa) {
    if (gpa >= 3.67) {
      return "Dean's List";
    } else if (gpa >= 2.00) {
      return 'Pass';
    } else {
      return 'Fail';
    }
  }

  void _calculateGPA() {
    double p1 = _getGradePoint(_controller1.text);
    double p2 = _getGradePoint(_controller2.text);
    double p3 = _getGradePoint(_controller3.text);

    setState(() {
      _gpa = (p1 + p2 + p3) / 3;
      _status = _getStatus(_gpa);
      _hasResult = true;
    });

    player.play(AssetSource('audio/result.mp3'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student GPA Calculator'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // IMAGE
            Image.asset('assets/images/logo.png', height: 100),
            const SizedBox(height: 20),

            // INPUT
            _buildInputRow('Subject 1:', _controller1),
            _buildInputRow('Subject 2:', _controller2),
            _buildInputRow('Subject 3:', _controller3),

            const SizedBox(height: 20),

            // BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _calculateGPA,
                child: const Text('Calculate GPA'),
              ),
            ),

            const SizedBox(height: 8),

            // RESET BUTTON
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  _controller1.clear();
                  _controller2.clear();
                  _controller3.clear();
                  setState(() {
                    _gpa = 0.0;
                    _status = '';
                    _hasResult = false;
                  });
                },
                child: const Text('Reset'),
              ),
            ),

            const SizedBox(height: 20),

            // OUTPUT
            if (_hasResult)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.blue),
                ),
                child: Column(
                  children: [
                    const Text('Final GPA Score:'),
                    Text(
                      _gpa.toStringAsFixed(2),
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(_status, style: const TextStyle(fontSize: 20)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputRow(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                  border: OutlineInputBorder(), hintText: '0-100'),
            ),
          ),
        ],
      ),
    );
  }
}
