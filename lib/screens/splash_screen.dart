import 'dart:async';
import 'package:flutter/material.dart';
import 'login_screen.dart'; // Pastikan path ini sesuai dengan file login Anda

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();

    // Memulai animasi fade-in setelah 500ms
    Future.delayed(Duration(milliseconds: 500), () {
      setState(() {
        _opacity = 1.0;
      });
    });

    // Berpindah ke Login Screen setelah 5 detik
    Timer(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Ganti warna background sesuai keinginan
      body: Center(
        child: AnimatedOpacity(
          duration: Duration(seconds: 2), // Durasi animasi logo muncul
          opacity: _opacity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Ganti 'assets/images/logo.png' dengan path logo Anda
              Image.asset('assets/images/logo.jpg', width: 200),
              SizedBox(height: 20),
              Text(
                "Wisata Bengkalis",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
