import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webingo_infotech_assignment/controller/splash_controller.dart';

class SplashScreen extends StatelessWidget {
  final SplashController controller = Get.put(SplashController());
  SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Company Logo
            Image.asset(
              'assets/images/webingo_logo.png',
              width: 200,
              height: 200,
              fit: BoxFit.contain,
            ),

            CupertinoActivityIndicator(radius: 12.0),
          ],
        ),
      ),
    );
  }
}
