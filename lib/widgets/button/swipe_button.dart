import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class SwipeToStart extends StatefulWidget {
  final VoidCallback onComplete;
  final bool isOnline;
  const SwipeToStart({
    super.key,
    required this.onComplete,
    this.isOnline = false,
  });

  @override
  State<SwipeToStart> createState() => _SwipeToStartState();
}

class _SwipeToStartState extends State<SwipeToStart>
    with SingleTickerProviderStateMixin {
  double _dragPosition = 0.0;
  late double _maxDrag;
  // bool _completed = false;

  @override
  Widget build(BuildContext context) {
    _maxDrag = MediaQuery.of(context).size.width - 100; // track width adjust

    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: widget.isOnline
            ? Theme.of(context).colorScheme.secondary
            : Theme.of(context).colorScheme.primary,
      ),
      child: Stack(
        children: [
          // Label
          Center(
            child: Text(
              "Swipe To Go ${widget.isOnline ? "Offline" : "Online"}",
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),

          // Draggable knob
          Positioned(
            left: _dragPosition,
            top: 0,
            bottom: 0,
            child: GestureDetector(
              onHorizontalDragUpdate: (details) {
                setState(() {
                  _dragPosition += details.delta.dx;
                  _dragPosition = _dragPosition.clamp(0, _maxDrag);
                });
              },
              onHorizontalDragEnd: (_) {
                if (_dragPosition > _maxDrag * 0.9) {
                  // Complete
                  setState(() => _dragPosition = 0);
                  widget.onComplete();
                } else {
                  // Reset
                  setState(() => _dragPosition = 0);
                }
              },
              child: Container(
                width: 100,
                decoration: BoxDecoration(),
                child: const Icon(
                  Iconsax.arrow_circle_right_copy,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
