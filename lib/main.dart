import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LedScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class LedScreen extends StatefulWidget {
  @override
  _LedScreenState createState() => _LedScreenState();
}

class _LedScreenState extends State<LedScreen> {
  bool isOn = false;

  void toggleLed() {
    setState(() {
      isOn = !isOn;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("LED Toggle")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // LED Circle
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isOn ? Colors.green : Colors.grey,
boxShadow: isOn
    ? [BoxShadow(color: Colors.green, blurRadius: 20)]
    : [],
              ),
            ),

            SizedBox(height: 20),

            // Button
            ElevatedButton(
              onPressed: toggleLed,
              child: Text(isOn ? "Turn OFF" : "Turn ON"),
            ),
          ],
        ),
      ),
    );
  }
}