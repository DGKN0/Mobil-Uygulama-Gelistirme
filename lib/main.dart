import 'package:flutter/material.dart';
import 'screens/detail_screen.dart';
import 'screens/home_screen.dart';
import 'screens/cart_screen.dart';

void main() {
  runApp(const WatchWorldApp());
}

class WatchWorldApp extends StatelessWidget {
  const WatchWorldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WatchWorld',
      debugShowCheckedModeBanner: false,

      // Uygulamanın genel tema ayarları
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF171717),
        scaffoldBackgroundColor: const Color(0xFFF5F0E6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFC5A059),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF171717),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),

      // Uygulamanın ana sayfası
      home: const HomeScreen(),
      routes: {
  '/detail': (context) => const DetailScreen(),
  '/cart': (context) => const CartScreen(),
},
    );
  }
}