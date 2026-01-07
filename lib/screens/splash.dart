import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class Splash extends StatefulWidget {
  const Splash({Key? key}) : super(key: key);

  @override
  _SplashState createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffCAC9C5),
      body: Center(
        child: Image.asset('assets/images/halsco_logo.png'),
      ),
    );
  }
}
