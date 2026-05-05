import 'package:flutter/material.dart';

class CenteredStatusView extends StatelessWidget {
  const CenteredStatusView({
    required this.leading,
    required this.title,
    required this.message,
    this.actions = const <Widget>[],
    super.key,
  });

  final Widget leading;
  final String title;
  final String message;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  leading,
                  const SizedBox(height: 20),
                  Text(
                    title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  if (actions.isNotEmpty) ...[
                    const SizedBox(height: 32),
                    ...actions,
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
