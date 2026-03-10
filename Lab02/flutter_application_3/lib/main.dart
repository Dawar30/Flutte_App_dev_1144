import 'package:flutter/material.dart';

void main() {
  runApp(const FlutterApp());
}

class FlutterApp extends StatelessWidget {
  const FlutterApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: "My Lab 3 App", home: mainScreen());
  }
}

class mainScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      body: SafeArea(
        //
        // child: Row(
        //     mainAxisAlignment: MainAxisAlignment.center,
        //     crossAxisAlignment: CrossAxisAlignment.stretch,
        //     children: [
        //   Icon(Icons.volume_down),
        //   Icon(Icons.bluetooth),
        //   Icon(Icons.wifi),
        //     ],
        // ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Child 1: Header
            Container(
              height: 100, 
              width: double.infinity, 
              color: Colors.blue
              ),

            // Exact 20px vertical spacing
            const SizedBox(
              height: 20
              ),

            // Child 2: Action button row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 100, 
                  width: 100, 
                  color: Colors.red
                  ),
                Container(
                  height: 100, 
                  width: 100, 
                  color: Colors.green
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
