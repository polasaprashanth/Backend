import 'package:flutter/material.dart';
import 'screens/location_screen.dart';

void main() {
  runApp(const TrustedNewsApp());
}

class TrustedNewsApp extends StatelessWidget {
  const TrustedNewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trusted News',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),

      // 👇 First screen
      home: const LocationScreen(),
    );
  }
}
