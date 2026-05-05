import 'package:flutter/material.dart';

import 'package:flutter_interop_fhir/app/ui/cards/app_card.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) => AppCard(
    color: Theme.of(context).colorScheme.secondaryContainer,
    child: Row(
      children: [
        const Icon(Icons.info_outline),
        const SizedBox(width: 12),
        Expanded(child: Text(message)),
      ],
    ),
  );
}
