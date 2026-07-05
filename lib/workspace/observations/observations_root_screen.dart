import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_interop_fhir/workspace/observations/bloc/observations_bloc.dart';
import 'package:flutter_interop_fhir/workspace/observations/bloc/observations_state.dart';
import 'package:flutter_interop_fhir/workspace/observations/ui/screens/observation_editor_sheet.dart';
import 'package:flutter_interop_fhir/workspace/observations/ui/screens/observations_loaded_screen.dart';
import 'package:flutter_interop_fhir/workspace/observations/ui/screens/observations_status_screen.dart';
import 'package:flutter_interop_fhir/workspace/ui/retained_health_state_widget.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

class ObservationsRootScreen extends StatelessWidget {
  const ObservationsRootScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final observationsBloc = context.read<ObservationsBloc>();

    return BlocBuilder<ObservationsBloc, ObservationsState>(
      builder: (context, observationsState) {
        final retainedLoadedState = observationsState.retainedLoadedState;

        return RefreshIndicator(
          onRefresh: observationsBloc.refresh,
          child: retainedLoadedState == null
              ? switch (observationsState) {
                  ObservationsStateInitial() =>
                    const ObservationsInitialScreen(),
                  ObservationsStateLoading() =>
                    const ObservationsLoadingScreen(),
                  ObservationsStateError(:final errorInfo) =>
                    ObservationsErrorScreen(errorMessage: errorInfo.message),
                  ObservationsStateLoaded() =>
                    const ObservationsLoadingScreen(),
                }
              : RetainedHealthStateWidget(
                  isLoading: observationsState.isLoading,
                  errorMessage: observationsState.transientError?.message,
                  child: ObservationsLoadedScreen(
                    snapshot: retainedLoadedState.snapshot,
                    observationSelection:
                        retainedLoadedState.observationSelection,
                    selectedRange: retainedLoadedState.range,
                    onSelectRange: observationsBloc.selectRange,
                    onSelectCategory:
                        observationsBloc.selectObservationCategory,
                    onCreateObservation: () =>
                        _editObservation(context, _defaultObservationInput()),
                    onEditObservation: (observation) {
                      final input = observation.toObservationInput();
                      if (input == null) {
                        return;
                      }
                      _editObservation(context, input);
                    },
                    onDeleteObservation: observationsBloc.deleteObservation,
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
    final observationsBloc = context.read<ObservationsBloc>();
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
      await observationsBloc.createObservation(updatedInput);
      return;
    }

    await observationsBloc.updateObservation(updatedInput);
  }
}
