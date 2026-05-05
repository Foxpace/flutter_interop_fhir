import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_interop_fhir/workspace/ui/home_shell_screen.dart';
import 'package:flutter_interop_fhir/workspace/workspace_bloc.dart';

class HomeShellRootScreen extends StatelessWidget {
  const HomeShellRootScreen({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) => HomeShellScreen(
    navigationShell: navigationShell,
    onRefresh: context.read<HealthBloc>().refresh,
  );
}
