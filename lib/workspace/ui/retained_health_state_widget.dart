import 'package:flutter/material.dart';

import 'package:flutter_interop_fhir/workspace/workspace_bloc.dart';

class RetainedHealthStateWidget extends StatefulWidget {
  const RetainedHealthStateWidget({
    required this.state,
    required this.child,
    super.key,
  });

  final HealthState state;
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
    _syncTransientError(widget.state.transientError?.message);
  }

  @override
  void didUpdateWidget(covariant RetainedHealthStateWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    final previousMessage = oldWidget.state.transientError?.message;
    final nextMessage = widget.state.transientError?.message;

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
      IgnorePointer(ignoring: widget.state.isLoading, child: widget.child),
      if (widget.state.isLoading)
        const Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: LinearProgressIndicator(),
        ),
    ],
  );
}
