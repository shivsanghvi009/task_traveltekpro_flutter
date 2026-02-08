import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/transitions/fade_route.dart';
import '../../home/presentation/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        FadePageRoute(page: const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Example Logo with Scale & Rotate animation
            const FlutterLogo(size: 100)
                .animate()
                .scale(duration: 800.ms, curve: Curves.bounceIn)
                .rotate(delay: 400.ms, duration: 600.ms),
            const SizedBox(height: 24),
            const Text(
              "PREMIUM APP",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ).animate().fadeIn(delay: 800.ms).moveY(begin: 20, end: 0),
          ],
        ),
      ),
    );
  }
}