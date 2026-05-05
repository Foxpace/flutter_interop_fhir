import 'package:flutter/material.dart';

class IconCircleBadge extends StatelessWidget {
  const IconCircleBadge({
    required this.size,
    required this.backgroundColor,
    this.icon,
    this.iconColor,
    this.iconSize,
    this.padding = EdgeInsets.zero,
    this.child,
    super.key,
  }) : assert(icon != null || child != null);

  final double size;
  final Color backgroundColor;
  final IconData? icon;
  final Color? iconColor;
  final double? iconSize;
  final EdgeInsetsGeometry padding;
  final Widget? child;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    padding: padding,
    decoration: BoxDecoration(shape: BoxShape.circle, color: backgroundColor),
    child: child ?? Icon(icon, size: iconSize, color: iconColor),
  );
}
