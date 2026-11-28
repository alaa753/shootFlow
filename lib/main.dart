import 'package:flutter/material.dart';

import 'screens/home_page.dart';

void main() {
  runApp(const ShootFlowApp());
}

class ShootFlowApp extends StatelessWidget {
  const ShootFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ShootFlow',
      theme: ThemeData(
        primaryColor: const Color(0xFF49382D),
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}
