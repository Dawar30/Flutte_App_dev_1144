import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const XyloPhoneApp());
}

class XyloPhoneApp extends StatelessWidget {
  const XyloPhoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const MyHomePage(title: 'Xylophone App'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final AudioPlayer _player = AudioPlayer();

  Future<void> _playNote(int noteNumber) async {
    await _player.play(AssetSource('note$noteNumber.wav'));
  }

  Widget buildButton({
    required Color color,
    required String text,
    required int noteNumber,
  }) {
    return Expanded(
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () => _playNote(noteNumber),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
          ),
          child: Text(text),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          buildButton(color: Colors.red, text: 'xylophone 1', noteNumber: 1),
          buildButton(color: Colors.orange, text: 'xylophone 2', noteNumber: 2),
          buildButton(color: Colors.yellow.shade700, text: 'xylophone 3', noteNumber: 3),
          buildButton(color: Colors.green, text: 'xylophone 4', noteNumber: 4),
          buildButton(color: Colors.teal, text: 'xylophone 5', noteNumber: 5),
          buildButton(color: Colors.blue, text: 'xylophone 6', noteNumber: 6),
          buildButton(color: Colors.purple, text: 'xylophone 7', noteNumber: 7),
        ],
      ),
    );
  }
}