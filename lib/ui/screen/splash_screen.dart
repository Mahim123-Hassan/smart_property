import 'package:flutter/material.dart';
import 'package:smart_property/ui/screen/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  @override
  void initState() {

    super.initState();
    _movetoNextScren();
  }
  Future<void> _movetoNextScren() async {
    await Future.delayed(Duration(seconds: 2));
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen()),
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              "assets/images/home.jpg",
              height: 150,
              width: 300,
            ),
          ),
          Text(
            "SMART PROPERTY",
            style: TextStyle(fontSize: 25, color: Colors.blue),
          ),
          CircularProgressIndicator(),
        ],
      ),
    );
  }
}
