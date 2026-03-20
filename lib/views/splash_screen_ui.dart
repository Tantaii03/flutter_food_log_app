import 'package:flutter/material.dart';
import 'dart:async';
import 'package:flutter_food_log_app/views/show_all_food_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          // เปลี่ยนตรงนี้เป็นชื่อ Class ของหน้า Show_all_food_ui ของคุณ
          builder: (context) => const ShowAllFoodUi(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    // ดึงความสูงหน้าจอมาใช้จัดตำแหน่ง
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xffFFF8E1),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TweenAnimationBuilder(
              duration: const Duration(milliseconds: 1200),
              tween: Tween<double>(begin: 0.8, end: 1.0),
              curve: Curves.elasticOut, // เอฟเฟกต์การเด้ง
              builder: (context, double scale, child) {
                return Transform.scale(
                  scale: scale,
                  child: child,
                );
              },
              child: Image.asset(
                'assets/images/logo.png',
                width: 320,
                height: 320,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'EatFoodList',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Color(0xff333333),
                letterSpacing: 1.5,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              '🥗 🍊 🍌 🥑 🍜 🥭',
              style: TextStyle(fontSize: 26),
            ),

            SizedBox(height: screenHeight * 0.1), // เว้นระยะห่าง 10% ของหน้าจอ

            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xffA5D6A7)),
              strokeWidth: 5,
            ),

            const SizedBox(height: 20),

            const Text(
              'Loading your healthy meals...',
              style: TextStyle(
                color: Color(0xff4CAF50),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
