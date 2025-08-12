import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:bank_pos/features/authentication/screens/login/login.dart';
import 'package:bank_pos/utils/constants/colors.dart';
import 'package:bank_pos/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

import '../../service/connectivity_manager.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double progressValue = 0.0;

  @override
  void initState() {
    super.initState();
    ConnectivityManager().initialize();
    _startLoading();
  }

  void _startLoading() {
    Future.delayed(Duration(milliseconds: 500), () {
      if (progressValue < 1.0) {
        setState(() {
          progressValue += 0.2;
        });
        _startLoading();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      nextScreen: LoginScreen(),
      splashIconSize: double.infinity,
      // duration: 3000,
      splashTransition: SplashTransition.fadeTransition,
      animationDuration: Duration(milliseconds: 500),

      splash: Stack(
        fit: StackFit.expand,
        children: [
          Opacity(
            opacity: 0.2,
            child: Image.asset(
              "assets/images/splashScreen/splash-back.png",
              fit: BoxFit.cover,
            ),
          ),


          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/logos/bkb-logo-two.png",
                width: POSSizes.imageThumbSize,
              ),
              SizedBox(height: 10),
              Text("BKB POS", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black) ),
              SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: LinearProgressIndicator(
                  value: progressValue,
                  minHeight: 5,
                  backgroundColor: Colors.white,
                  valueColor: AlwaysStoppedAnimation<Color>(POSColors.primary),
                ),
              ),
              SizedBox(height: 10),
            ],
          ),
        ],
      ),
    );
  }
}
