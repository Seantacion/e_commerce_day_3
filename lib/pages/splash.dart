import 'package:e_commerce/pages/dashboard.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void afterLoading() {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return Dashboard();
    }));
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), afterLoading);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          "assets/logo/Converse_logo.png",
          width: MediaQuery.of(context).size.width * 0.3,
          ),
      ),
    );
  }
}