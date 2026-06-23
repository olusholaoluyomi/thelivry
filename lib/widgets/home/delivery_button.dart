import 'package:flutter/material.dart';

class StartDelivryButton extends StatefulWidget {
  const StartDelivryButton({
    super.key,
    this.onTap,
    this.titleColor,
    this.bgColor,
    required this.image,
    required this.description,
    required this.heading,
  });
  final void Function()? onTap;
  final Widget image;
  final String heading;
  final String description;
  final Color? titleColor;
  final Color? bgColor;

  @override
  State<StartDelivryButton> createState() => _StartDelivryButtonState();
}

class _StartDelivryButtonState extends State<StartDelivryButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: BoxDecoration(
          color: widget.bgColor ?? Color(0xFFEFFBEF),
          borderRadius: BorderRadius.all(
            Radius.circular(8),
          ),
        ),
        child: Row(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: SizedBox(
                width: 238,
                child: Column(
                  spacing: 5,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.heading,
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                            fontWeight: FontWeight.w600,
                            color: widget.titleColor ??
                                Theme.of(context).primaryColor,
                          ),
                    ),
                    Text(
                      widget.description,
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                            color: Color(0xFF7D827D),
                          ),
                    ),
                  ],
                ),
              ),
            ),
            widget.image
          ],
        ),
      ),
    );
  }
}
