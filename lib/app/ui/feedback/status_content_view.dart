import 'package:flutter/material.dart';

import 'package:flutter_interop_fhir/app/ui/cards/notice_card.dart';
import 'package:flutter_interop_fhir/app/ui/layout/app_scroll_body.dart';

class StatusContentView extends StatelessWidget {
  const StatusContentView({
    required this.header,
    required this.message,
    this.actions,
    super.key,
  });

  final Widget header;
  final Widget? actions;
  final String message;

  @override
  Widget build(BuildContext context) => AppScrollBody(
    children: [
      header,
      if (actions != null) ...[const SizedBox(height: 16), actions!],
      const SizedBox(height: 16),
      NoticeCard(message: message),
    ],
  );
}
