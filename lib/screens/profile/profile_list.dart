import 'package:flutter/material.dart';

class MenuItem {
  final Widget icon;
  final String text;
  final Color? color;
  final VoidCallback onTap;
  final bool rightArrow;

  MenuItem({
    required this.icon,
    required this.text,
    required this.onTap,
    this.rightArrow = true,
    this.color,
  });
}

class MenuSection {
  final String? heading;
  final List<MenuItem> children;
  final bool hasBottom;

  MenuSection({
    this.heading,
    required this.children,
    this.hasBottom = true,
  });
}
