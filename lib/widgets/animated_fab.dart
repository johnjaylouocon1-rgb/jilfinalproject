// lib/widgets/animated_fab.dart

import 'package:flutter/material.dart';
import '../constants/app_colors.dart'; // Ensure this points to your color constants

class AnimatedFloatingActionButton extends StatefulWidget {
  final VoidCallback onPressed;

  AnimatedFloatingActionButton({required this.onPressed});

  @override
  _AnimatedFloatingActionButtonState createState() =>
      _AnimatedFloatingActionButtonState();
}

class _AnimatedFloatingActionButtonState
    extends State<AnimatedFloatingActionButton> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController =
        AnimationController(vsync: this, duration: Duration(milliseconds: 200));
    _scaleAnimation =
        Tween<double>(begin: 1.0, end: 1.1).animate(_animationController)
          ..addListener(() {
            setState(() {});
          });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: FloatingActionButton(
        onPressed: () {
          widget.onPressed();
          _animationController.forward(from: 0.0); // Trigger animation on press
        },
        backgroundColor: AppColors.primary,
        child: Icon(Icons.add),
        elevation: 10.0,
        tooltip: 'Add New Item',
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
