import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class FloatingButton extends StatefulWidget {
  const FloatingButton({Key? key}) : super(key: key);

  @override
  State<FloatingButton> createState() => _FloatingButtonState();
}

class _FloatingButtonState extends State<FloatingButton>
    with TickerProviderStateMixin {
  late AnimationController _animationController = AnimationController(
      duration: Duration(
        milliseconds: 50,
      ),
      vsync: this,
      lowerBound: 0.0,
      upperBound: 0.2)
    ..addListener(() {
      setState(() {});
    });

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
        duration: Duration(
          milliseconds: 50,
        ),
        vsync: this,
        lowerBound: 0.0,
        upperBound: 0.2)
      ..addListener(() {
        setState(() {});
      });
  }

  @override
  Widget build(BuildContext context) {
    double scale = 1 - _animationController.value;
    return GestureDetector(
      onTapDown: OnTapDown,
      // onTapUp: OnTapUp,
      onTapCancel: OnTapCancel,
      child: Transform.scale(
        scale: scale,
        child: FloatingActionButton(
          onPressed: () {
            Navigator.pushNamed(context, '/create');
          },
          child: Icon(
            Icons.add,
            color: Colors.white,
          ),
          backgroundColor: Vx.gray600,
          tooltip: "Create Post",
        ),
      ),
    );
  }

  OnTapDown(TapDownDetails details) {
    _animationController.forward();
  }

  OnTapUp(TapUpDetails details) {
    _animationController.reverse();
  }

  OnTapCancel() {
    _animationController.reverse();
  }
}
