import 'package:flutter/material.dart';

class StarRating extends StatefulWidget {
  final int starCount;
  final double starSize;
  final ValueChanged<int>? onRatingChanged;

  const StarRating({
    super.key,
    this.starCount = 5,
    this.starSize = 26,
    this.onRatingChanged,
  });

  @override
  State<StarRating> createState() => _StarRatingState();
}

class _StarRatingState extends State<StarRating> {
  int currentRating = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.starCount, (index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              currentRating = index + 1; // fill all up to tapped star
            });
            if (widget.onRatingChanged != null) {
              widget.onRatingChanged!(currentRating);
            }
          },
          child: Icon(
            index < currentRating ? Icons.star : Icons.star_border,
            color: index < currentRating ? Colors.amber : Colors.grey,
            size: widget.starSize,
          ),
        );
      }),
    );
  }
}
