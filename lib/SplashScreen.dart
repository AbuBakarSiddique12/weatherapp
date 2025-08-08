import 'dart:ui';
import 'package:flutter/material.dart';
import 'LocationScreen.dart'; // Make sure this file exists

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFA1C4FD),
              Color(0xFFC2E9FB)
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App Logo
              Container(
                height: 180,
                width: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(0),
                child: ClipOval(
                  child: Image.asset(
                    'assets/image/cloud.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // App Title
              const Text(
                'SkyCast',
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 10),
              const Text(
                'Your weather, your way.',
                style: TextStyle(
                  fontSize: 26,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 30),
              ElevatedButton(onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LocationScreen()),
                );
              }, child: Text('Get Started'))

            ],
          ),
        ),
      ),
    );
  }
}
