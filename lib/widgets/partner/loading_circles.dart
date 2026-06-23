import 'package:flutter/material.dart';

class LoadingCircles extends StatefulWidget {
  const LoadingCircles({super.key});

  @override
  State<LoadingCircles> createState() => _LoadingCirclesState();
}

class _LoadingCirclesState extends State<LoadingCircles>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _middleScale;
  late Animation<double> _outerScale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2), // total loop duration
    )..repeat();

    // Middle circle animates first half
    _middleScale = Tween<double>(begin: 1.0, end: 2).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeInOut),
      ),
    );

    // Outer circle animates second half
    _outerScale = Tween<double>(begin: 1.0, end: 1.3).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 1.0, curve: Curves.easeInOut),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      height: 200,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            alignment: Alignment.center,
            children: [
              // Outer circle
              Transform.scale(
                scale: _outerScale.value,
                child: Container(
                  width: 140,
                  height: 140,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEFFBEF),
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              // Middle circle
              Transform.scale(
                scale: _middleScale.value,
                child: Container(
                  width: 63.3,
                  height: 63.3,
                  decoration: const BoxDecoration(
                    color: Color(0xFFDEF7DE),
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              // Inner circle (static)
              Container(
                width: 53.3,
                height: 53.3,
                decoration: const BoxDecoration(
                  color: Color(0xFF76BC76),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
