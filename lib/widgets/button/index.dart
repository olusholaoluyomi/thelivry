import 'package:flutter/material.dart';

enum Type { solid, outline }

enum Variant { green, white, orange, red }

class Button extends StatefulWidget {
  const Button({
    super.key,
    this.type = Type.solid,
    this.variant = Variant.green,
    required this.text,
    this.onPressed,
    this.style,
    final Widget? prefixIcon,
    this.loading = false,
    this.disabled = false,
    this.icon,
    this.side,
    this.minimumSize,
  });

  final Type type;
  final Variant variant;
  final String text;
  final void Function()? onPressed;
  final ButtonStyle? style;
  final bool loading;
  final bool disabled;
  final BorderSide? side;
  final Widget? icon;
  final Size? minimumSize;

  @override
  State<Button> createState() => _ButtonState();
}

class _ButtonState extends State<Button> {
  @override
  Widget build(BuildContext context) {
    if (widget.type == Type.solid) {
      return TextButton.icon(
        style: TextButton.styleFrom(
          minimumSize: widget.minimumSize ?? const Size(double.infinity, 52),
          disabledBackgroundColor: widget.variant == Variant.green
              ? const Color(0xFFC0D8C0)
              : Colors.white,
          backgroundColor: widget.variant == Variant.green
              ? Theme.of(context).colorScheme.primary
              : Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(12),
            ),
          ),
        ),
        icon: widget.loading
            ? SizedBox(
                height: 16,
                width: 16,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : widget.icon,
        onPressed: widget.loading || widget.disabled ? null : widget.onPressed,
        label: Text(
          widget.text,
          style: TextStyle(
            color: widget.variant == Variant.green
                ? Colors.white
                : Theme.of(context).colorScheme.primary,
            fontSize: 16,
            fontWeight: FontWeight.w700,
            height: 17.6 / 16,
          ),
        ),
      );
    }

    Color side = Color(0xFF1A1A1A);
    Color text = Color(0xFF4B4E4B);
    if (widget.variant == Variant.orange) {
      side = Theme.of(context).colorScheme.secondary;
      text = Theme.of(context).colorScheme.secondary;
    } else if (widget.variant == Variant.green) {
      side = Theme.of(context).colorScheme.primary;
      text = Theme.of(context).colorScheme.primary;
    } else if (widget.variant == Variant.red) {
      side = Color(0xFFEF4444);
      text = Color(0xFFEF4444);
    }

    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        minimumSize: widget.minimumSize ?? const Size(double.infinity, 52),
        side: widget.side ??
            BorderSide(
              width: 1,
              color: side,
            ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(12),
          ),
        ),
      ),
      icon: widget.loading
          ? SizedBox(
              height: 16,
              width: 16,
              child: CircularProgressIndicator(
                color: side,
                strokeWidth: 2,
              ),
            )
          : widget.icon,
      onPressed: widget.loading || widget.disabled ? null : widget.onPressed,
      label: Text(
        widget.text,
        style: TextStyle(
          color: text,
          fontSize: 16,
          fontWeight: FontWeight.w700,
          height: 17.6 / 16,
        ),
      ),
    );
  }
}
