import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_interop_fhir/app/app_routes.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

class HomeShellScreen extends StatelessWidget {
  const HomeShellScreen({
    required this.navigationShell,
    required this.onRefresh,
    required this.onOpenSettings,
    required this.selectedPatient,
    super.key,
  });

  final StatefulNavigationShell navigationShell;
  final VoidCallback onRefresh;
  final VoidCallback onOpenSettings;
  final LocalPatientProfile? selectedPatient;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: _HomeShellTitle(currentIndex: navigationShell.currentIndex),
      actions: [
        _HomeShellAppBarActions(
          currentIndex: navigationShell.currentIndex,
          onRefresh: onRefresh,
          onOpenSettings: onOpenSettings,
          selectedPatient: selectedPatient,
        ),
      ],
    ),
    body: navigationShell,
    bottomNavigationBar: _HomeShellNavigationBar(
      navigationShell: navigationShell,
    ),
  );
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
    required this.onOpenSettings,
    required this.selectedPatient,
  });

  final int currentIndex;
  final VoidCallback onRefresh;
  final VoidCallback onOpenSettings;
  final LocalPatientProfile? selectedPatient;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconButton(
        tooltip: 'Open Health Connect',
        onPressed: onOpenSettings,
        icon: const Icon(Icons.favorite_outline_rounded),
      ),
      if (currentIndex == 1) _PatientQrAction(profile: selectedPatient),
      IconButton(
        tooltip: 'Refresh',
        onPressed: onRefresh,
        icon: const Icon(Icons.refresh_rounded),
      ),
    ],
  );
}

class _PatientQrAction extends StatelessWidget {
  const _PatientQrAction({required this.profile});

  final LocalPatientProfile? profile;

  @override
  Widget build(BuildContext context) {
    final selectedProfile = profile;
    if (selectedProfile == null) {
      return const SizedBox.shrink();
    }

    return IconButton(
      tooltip: 'Show QR Code',
      onPressed: () => context.push(AppRoutes.qrCode, extra: selectedProfile),
      icon: const Icon(Icons.qr_code_rounded),
    );
  }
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
