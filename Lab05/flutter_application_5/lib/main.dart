import "package:flutter/material.dart";

void main() {
  runApp(const profileDashboard());
}

class profileDashboard extends StatelessWidget {
  const profileDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Interactive Profile Dashboard",
      home: homeScreen(),
    );
  }
}

class homeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                CircleAvatar(
                  radius: 100.0,
                  backgroundImage: NetworkImage(
                    "https://avatars.githubusercontent.com/u/12345678?v=4",
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  "John Doe",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  "Mobile App Developer",
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
