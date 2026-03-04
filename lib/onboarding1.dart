import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding1Copy extends StatefulWidget {
  const Onboarding1Copy({super.key});

  @override
  State<Onboarding1Copy> createState() => _Onboarding1CopyState();
}

class _Onboarding1CopyState extends State<Onboarding1Copy> {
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
                        Image.asset('assets/images/GATONOMIA_(11).png'),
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
                          count: 3,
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
                        Navigator.pushNamed(context, '/onboarding2');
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