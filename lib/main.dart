import 'package:flutter/material.dart';

// ONBOARDINGS
import 'onboarding1.dart';
import 'onboarding2.dart';
import 'onboarding3.dart';

// TELAS
import 'login_page.dart';
import 'home.dart';
import 'registro.dart';
import 'tela_inicial.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Seu App',
      theme: ThemeData(
        useMaterial3: true,
      ),

      // ROTA INICIAL
      initialRoute: '/',

      // ROTAS
      routes: {
        '/': (context) => const Onboarding1Copy(),
        '/onboarding2': (context) => const Onboarding1CopyCopy(),
        '/onboarding3': (context) => const Onboarding1CopyCopyCopy(),
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomeWidget(),
        '/registro': (context) => const Registro(),
        '/tela_inicial': (context) => const TelaInicial(),
      },
    );
  }
}