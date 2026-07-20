import 'dart:async';
import 'package:flutter/material.dart';
import 'package:multirolebaseapp/STudent_Screen.dart';
import 'package:multirolebaseapp/Teacher_view.dart';
import 'package:multirolebaseapp/login_Screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    checkLoginStatus();
  }

  void checkLoginStatus() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    // Using consistent keys: "isLogin" and "userType"
    bool isLogin = sp.getBool("isLogin") ?? false;
    String userType = sp.getString("userType") ?? '';

    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;

      if (isLogin) {
        if (userType == 'Student') {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const StudentScreen()));
        } else if (userType == 'Teacher') {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const TeacherView()));
        } else {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
        }
      } else {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.teal,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.school_rounded, size: 80, color: Colors.white),
            SizedBox(height: 20),
            Text(
              "Multi-Role Portal",
              style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: 1),
            ),
            SizedBox(height: 30),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}