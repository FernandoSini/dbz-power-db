import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:http/http.dart' as http;

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  double loadingProgress = 0;
  Timer? timer;

  
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    timer = Timer.periodic(const Duration(seconds: 2), (_) async {
      setState(() {
      
        loadingProgress += 0.05;
      });
      
      if(loadingProgress >= 1){
        if(!mounted) return;
        timer?.cancel();
        if (kDebugMode) {
          print("SplashPage: Navigator.pushReplacementNamed(context, '/');");
        }
        Navigator.pushReplacementNamed(context, "/");
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.transparent,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.light,
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        extendBody: false,
        extendBodyBehindAppBar: false,
        body: SizedBox(
          height: MediaQuery.sizeOf(context).height,
          width: MediaQuery.sizeOf(context).width,
          child: Stack(
            fit: StackFit.passthrough,
            children: [
              Image.asset('./assets/dragon_ball_splash.png', fit: BoxFit.cover),
              Positioned(
                bottom: 0,
                child: SafeArea(
                  bottom: true,
                  child: Column(
                    children: [
                      Text(
                        'Loading...',

                        style: TextStyle(
                          color: Colors.orange,
                          fontSize: 20,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Saiyan',
                        ),
                      ),
                      Container(
                        height: 30,
                        width: MediaQuery.sizeOf(context).width,
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: LinearProgressIndicator(
                          value: loadingProgress,
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.white,
                          backgroundColor: Colors.indigo[900],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
