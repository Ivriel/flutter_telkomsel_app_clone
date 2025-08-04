import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:telkomsel_app/screens/bottom_nav_bar.dart';
import 'package:telkomsel_app/themes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]); // biar cuma bisa portait gabisa landscape
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle( // buat agar navigasi device jadi transparent 
      statusBarColor: Colors.transparent
    ));
    return MaterialApp(
      title: 'Telkomsel App Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(bottomNavigationBarTheme: BottomNavigationBarThemeData(
        selectedItemColor: redColor // buat kasih warna item yang dipiluh di bottom nav bar 
      )),
      home: const BottomNavBar(),
    );
  }
}