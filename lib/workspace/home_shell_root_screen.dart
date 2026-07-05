import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_interop_fhir/di/injector.dart';
import 'package:flutter_interop_fhir/workspace/observations/bloc/observations_bloc.dart';
import 'package:flutter_interop_fhir/workspace/patient/bloc/patient_bloc.dart';
import 'package:flutter_interop_fhir/workspace/patient/bloc/patient_state.dart';
import 'package:flutter_interop_fhir/workspace/ui/home_shell_screen.dart';

class HomeShellRootScreen extends StatelessWidget {
  const HomeShellRootScreen({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
    providers: [
      BlocProvider<ObservationsBloc>(
        create: (_) => getIt<ObservationsBloc>()..initialLoad(),
      ),
      BlocProvider<PatientBloc>(
        create: (_) => getIt<PatientBloc>()..initialLoad(),
      ),
    ],
    child: _HomeShellContent(navigationShell: navigationShell),
  );
}

class _HomeShellContent extends StatefulWidget {
  const _HomeShellContent({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  State<_HomeShellContent> createState() => _HomeShellContentState();
}

class _HomeShellContentState extends State<_HomeShellContent>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      context.read<ObservationsBloc>().refresh();
      context.read<PatientBloc>().refresh();
    }
  }

  @override
  Widget build(BuildContext context) => BlocBuilder<PatientBloc, PatientState>(
    buildWhen: (previous, current) =>
        previous.retainedLoadedState?.patientSelection.displayProfile !=
        current.retainedLoadedState?.patientSelection.displayProfile,
    builder: (context, patientState) => HomeShellScreen(
      navigationShell: widget.navigationShell,
      selectedPatient:
          patientState.retainedLoadedState?.patientSelection.displayProfile,
      onRefresh: () => _refreshCurrentBranch(context),
      onOpenSettings: () => _openSettingsForCurrentBranch(context),
    ),
  );

  void _refreshCurrentBranch(BuildContext context) {
    if (widget.navigationShell.currentIndex == 1) {
      context.read<PatientBloc>().refresh();
      return;
    }
    context.read<ObservationsBloc>().refresh();
  }

  void _openSettingsForCurrentBranch(BuildContext context) {
    if (widget.navigationShell.currentIndex == 1) {
      context.read<PatientBloc>().openSettings();
      return;
    }
    context.read<ObservationsBloc>().openSettings();
  }
}
