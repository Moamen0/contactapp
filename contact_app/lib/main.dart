import 'package:contact_app/HomeScreen/homeScreen.dart';
import 'package:contact_app/splashScreen/splashScreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(scaffoldBackgroundColor: Color(0xff29384D)),
      debugShowCheckedModeBanner: false,
      initialRoute: Splashscreen.routeName,
      routes: {
        Splashscreen.routeName: (context) => Splashscreen(),
        Homescreen.routeName: (context) => Homescreen(),
      },
    );
  }
}
