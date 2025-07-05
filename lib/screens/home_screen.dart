import 'package:flutter/material.dart';
import 'package:miuni_entrance_project/core/constants/strings.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(appName),
        backgroundColor: Color(0xFF4563F6),
      ),
      body: Center(
        child: Text(
          "Home Page",

        ),
      ),
    );
  }
}
