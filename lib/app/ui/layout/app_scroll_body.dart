import 'package:flutter/material.dart';

class AppScrollBody extends StatelessWidget {
  const AppScrollBody({
    required this.children,
    this.padding = const EdgeInsets.fromLTRB(16, 16, 16, 32),
    super.key,
  });

  final List<Widget> children;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => ListView(
    physics: const AlwaysScrollableScrollPhysics(),
    padding: padding,
    children: children,
  );
}
