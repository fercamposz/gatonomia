import 'package:flutter/material.dart';

class Onboarding1CopyCopyCopy extends StatelessWidget {
  const Onboarding1CopyCopyCopy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, '/login');
          },
          child: const Text("IR PARA LOGIN"),
        ),
      ),
    );
  }
}