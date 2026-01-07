import 'package:flutter/material.dart';

class CustomBackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent, // Makes sure ripple shows over AppBar
      shape: CircleBorder(),     // Ensures ripple is circular
      child: InkWell(
        customBorder: CircleBorder(), // Ripple stays circular
        splashColor: Colors.greenAccent.withOpacity(0.3),
        onTap: () {
          Navigator.of(context).maybePop();
        },
        child: Padding(
          padding: EdgeInsets.all(12.0), // Adjust for touch target size
          child: Icon(Icons.arrow_back, color: Colors.grey),
        ),
      ),
    );
  }
}