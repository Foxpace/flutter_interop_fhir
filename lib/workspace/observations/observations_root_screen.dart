import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_interop_fhir/workspace/observations/ui/screens/observation_editor_sheet.dart';
import 'package:flutter_interop_fhir/workspace/observations/ui/screens/observations_loaded_screen.dart';
import 'package:flutter_interop_fhir/workspace/observations/ui/screens/observations_status_screen.dart';
import 'package:flutter_interop_fhir/workspace/ui/retained_health_state_widget.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';
import 'package:flutter_interop_fhir/workspace/workspace_bloc.dart';

class ObservationsRootScreen extends StatelessWidget {
  const ObservationsRootScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final healthBloc = context.read<HealthBloc>();

    return BlocBuilder<HealthBloc, HealthState>(
      builder: (context, healthState) {
        final retainedLoadedState = healthState.retainedLoadedState;

        return RefreshIndicator(
          onRefresh: healthBloc.refresh,
          child: retainedLoadedState == null
              ? switch (healthState) {
                  HealthStateInitial() => const ObservationsInitialScreen(),
                  HealthStateLoading() => const ObservationsLoadingScreen(),
                  HealthStateError(:final errorInfo) => ObservationsErrorScreen(
                    errorMessage: errorInfo.message,
                  ),
                  HealthStateLoaded() => const ObservationsLoadingScreen(),
                }
              : RetainedHealthStateWidget(
                  state: healthState,
                  child: ObservationsLoadedScreen(
                    snapshot: retainedLoadedState.snapshot,
                    observationSelection:
                        retainedLoadedState.observationSelection,
                    onSelectCategory: healthBloc.selectObservationCategory,
                    onCreateObservation: () =>
                        _editObservation(context, _defaultObservationInput()),
                    onEditObservation: (observation) {
                      final input = observation.toObservationInput();
                      if (input == null) {
                        return;
                      }
                      _editObservation(context, input);
                    },
                    onDeleteObservation: healthBloc.deleteObservation,
                  ),
                ),
        );
      },
    );
  }

  HealthObservationInput _defaultObservationInput() => HealthObservationInput(
    type: HealthObservationRecordType.weight,
    effectiveAt: DateTime.now(),
    primaryValue: 70,
  );

  Future<void> _editObservation(
    BuildContext context,
    HealthObservationInput input,
  ) async {
    final healthBloc = context.read<HealthBloc>();
    final updatedInput = await showModalBottomSheet<HealthObservationInput>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => ObservationEditorSheet(input: input),
    );
    if (!context.mounted || updatedInput == null) {
      return;
    }

    if (updatedInput.recordId == null) {
      await healthBloc.createObservation(updatedInput);
      return;
    }

    await healthBloc.updateObservation(updatedInput);
  }
}
