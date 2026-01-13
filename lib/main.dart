import 'package:flutter/material.dart';
import 'welcome_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'JadwalKu - Mashfa Kamal Faza',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 0, 102, 150),
          brightness: Brightness.light,
          primary: const Color.fromARGB(255, 0, 95, 150),
          secondary: Colors.amber,
        ),
        scaffoldBackgroundColor: Colors.grey[50],
        cardTheme: const CardThemeData(
          // <--- Ubah ke CardThemeData di sini
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(20),
            ), // Atau BorderRadius.all(Radius.circular(20))
          ),
        ),
      ),
      home: const WelcomeScreen(),
    );
  }
}
