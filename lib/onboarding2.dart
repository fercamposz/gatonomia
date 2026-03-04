import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding1CopyCopy extends StatefulWidget {
  const Onboarding1CopyCopy({super.key});

  @override
  State<Onboarding1CopyCopy> createState() =>
      _Onboarding1CopyCopyState();
}

class _Onboarding1CopyCopyState extends State<Onboarding1CopyCopy> {
  final PageController _controller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/images/GATONOMIA_(5).png',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Column(
            children: [
              const SizedBox(height: 180),
              Expanded(
                child: Stack(
                  children: [
                    PageView(
                      controller: _controller,
                      children: [
                        Image.asset('assets/images/GATONOMIA_(12).png'),
                        Image.asset('assets/images/GATONOMIA_(13).png'),
                      ],
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: SmoothPageIndicator(
                          controller: _controller,
                          count: 2,
                          effect: const SlideEffect(
                            dotHeight: 8,
                            dotWidth: 8,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/login');
                      },
                      child: const Text(
                        "PULAR",
                        style: TextStyle(
                            color: Color(0xFF048774),
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/onboarding3');
                      },
                      child: const Text(
                        "PRÓXIMO",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}