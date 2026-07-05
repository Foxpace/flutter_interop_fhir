import 'package:flutter/material.dart';

class RetainedHealthStateWidget extends StatefulWidget {
  const RetainedHealthStateWidget({
    required this.isLoading,
    required this.errorMessage,
    required this.child,
    super.key,
  });

  final bool isLoading;
  final String? errorMessage;
  final Widget child;

  @override
  State<RetainedHealthStateWidget> createState() =>
      _RetainedHealthStateWidgetState();
}

class _RetainedHealthStateWidgetState extends State<RetainedHealthStateWidget> {
  static const _snackBarDuration = Duration(seconds: 4);

  @override
  void initState() {
    super.initState();
    _syncTransientError(widget.errorMessage);
  }

  @override
  void didUpdateWidget(covariant RetainedHealthStateWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    final previousMessage = oldWidget.errorMessage;
    final nextMessage = widget.errorMessage;

    if (previousMessage != nextMessage) {
      _syncTransientError(nextMessage);
    }
  }

  void _syncTransientError(String? message) {
    if (message == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }

        ScaffoldMessenger.maybeOf(context)?.hideCurrentSnackBar();
      });
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      final messenger = ScaffoldMessenger.maybeOf(context);
      if (messenger == null) {
        return;
      }

      messenger.hideCurrentSnackBar();
      messenger.showSnackBar(
        SnackBar(
          content: Text(message),
          duration: _snackBarDuration,
          behavior: SnackBarBehavior.floating,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      IgnorePointer(ignoring: widget.isLoading, child: widget.child),
      if (widget.isLoading)
        const Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: LinearProgressIndicator(),
        ),
    ],
  );
}
