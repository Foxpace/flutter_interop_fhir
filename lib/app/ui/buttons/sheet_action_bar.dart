import 'package:flutter/material.dart';

class SheetActionBar extends StatelessWidget {
  const SheetActionBar({
    required this.primaryLabel,
    required this.onPrimaryPressed,
    required this.onCancelPressed,
    this.cancelLabel = 'Cancel',
    super.key,
  });

  final String primaryLabel;
  final String cancelLabel;
  final VoidCallback onPrimaryPressed;
  final VoidCallback onCancelPressed;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      TextButton(onPressed: onCancelPressed, child: Text(cancelLabel)),
      const SizedBox(width: 8),
      FilledButton(onPressed: onPrimaryPressed, child: Text(primaryLabel)),
    ],
  );
}
