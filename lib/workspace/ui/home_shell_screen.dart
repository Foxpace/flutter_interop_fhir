import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_interop_fhir/app/app_routes.dart';
import 'package:flutter_interop_fhir/workspace/workspace_bloc.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

class HomeShellScreen extends StatelessWidget {
  const HomeShellScreen({
    required this.navigationShell,
    required this.onRefresh,
    super.key,
  });

  final StatefulNavigationShell navigationShell;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: _HomeShellTitle(currentIndex: navigationShell.currentIndex),
      actions: [
        _HomeShellAppBarActions(
          currentIndex: navigationShell.currentIndex,
          onRefresh: onRefresh,
        ),
      ],
    ),
    body: navigationShell,
    bottomNavigationBar: _HomeShellNavigationBar(
      navigationShell: navigationShell,
    ),
  );

  static LocalPatientProfile? _extractSelectedPatient(HealthState state) =>
      state.retainedLoadedState?.patientSelection.displayProfile;
}

class _HomeShellTitle extends StatelessWidget {
  const _HomeShellTitle({required this.currentIndex});

  final int currentIndex;

  static const _titles = ['Observations', 'Patient'];

  @override
  Widget build(BuildContext context) => Text(
    _titles[currentIndex],
    style: Theme.of(
      context,
    ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
  );
}

class _HomeShellAppBarActions extends StatelessWidget {
  const _HomeShellAppBarActions({
    required this.currentIndex,
    required this.onRefresh,
  });

  final int currentIndex;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconButton(
        tooltip: 'Open Health Connect',
        onPressed: () => context.read<HealthBloc>().openSettings(),
        icon: const Icon(Icons.favorite_outline_rounded),
      ),
      if (currentIndex == 1) const _PatientQrAction(),
      IconButton(
        tooltip: 'Refresh',
        onPressed: onRefresh,
        icon: const Icon(Icons.refresh_rounded),
      ),
    ],
  );
}

class _PatientQrAction extends StatelessWidget {
  const _PatientQrAction();

  @override
  Widget build(BuildContext context) => BlocBuilder<HealthBloc, HealthState>(
    buildWhen: (previous, current) =>
        HomeShellScreen._extractSelectedPatient(previous) !=
        HomeShellScreen._extractSelectedPatient(current),
    builder: (context, state) {
      final profile = HomeShellScreen._extractSelectedPatient(state);
      if (profile == null) {
        return const SizedBox.shrink();
      }

      return IconButton(
        tooltip: 'Show QR Code',
        onPressed: () => context.push(AppRoutes.qrCode, extra: profile),
        icon: const Icon(Icons.qr_code_rounded),
      );
    },
  );
}

class _HomeShellNavigationBar extends StatelessWidget {
  const _HomeShellNavigationBar({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) => NavigationBar(
    selectedIndex: navigationShell.currentIndex,
    onDestinationSelected: (index) {
      navigationShell.goBranch(
        index,
        initialLocation: index == navigationShell.currentIndex,
      );
    },
    destinations: const [
      NavigationDestination(
        icon: Icon(Icons.monitor_heart_outlined),
        selectedIcon: Icon(Icons.monitor_heart),
        label: 'Observations',
      ),
      NavigationDestination(
        icon: Icon(Icons.person_outline),
        selectedIcon: Icon(Icons.person),
        label: 'Patient',
      ),
    ],
  );
}
