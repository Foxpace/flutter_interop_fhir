import 'package:flutter/material.dart';

import 'package:flutter_interop_fhir/app/ui/cards/app_card.dart';

class EmptyCard extends StatelessWidget {
  const EmptyCard({required this.title, required this.message, super.key});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: const EdgeInsets.all(18),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text(message),
      ],
    ),
  );
}
