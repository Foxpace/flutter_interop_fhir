import 'package:flutter/material.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color,
    this.clipBehavior = Clip.none,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final Clip clipBehavior;

  @override
  Widget build(BuildContext context) => Card(
    color: color,
    clipBehavior: clipBehavior,
    child: Padding(padding: padding, child: child),
  );
}
