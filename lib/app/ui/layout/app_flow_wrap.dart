import 'package:flutter/material.dart';

class AppFlowWrap extends StatelessWidget {
  const AppFlowWrap({
    required this.children,
    this.spacing = 10,
    this.runSpacing = 10,
    super.key,
  });

  final List<Widget> children;
  final double spacing;
  final double runSpacing;

  @override
  Widget build(BuildContext context) =>
      Wrap(spacing: spacing, runSpacing: runSpacing, children: children);
}
