import 'package:flutter/material.dart';
import 'package:smart_property/ui/screen/splash_screen.dart';
class Smart_property extends StatefulWidget {
  const Smart_property({super.key});

  @override
  State<Smart_property> createState() => _Smart_propertyState();
}

class _Smart_propertyState extends State<Smart_property> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(


      ),
    );
  }
}
