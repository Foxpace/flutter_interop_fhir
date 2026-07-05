import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:flutter_interop_fhir/di/logger_mixin.dart';
import 'package:flutter_interop_fhir/workspace/bloc/health_bloc_extensions.dart';
import 'package:flutter_interop_fhir/workspace/observations/bloc/observations_state.dart';
import 'package:flutter_interop_fhir/workspace/observations/repo/observations_repository.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

@injectable
class ObservationsBloc extends Cubit<ObservationsState> with LoggerMixin {
  ObservationsBloc({required ObservationsRepository observationsRepository})
    : _observationsRepository = observationsRepository,
      super(const ObservationsState.initial());

  final ObservationsRepository _observationsRepository;

  Future<void> initialLoad() {
    if (state is! ObservationsStateInitial) {
      return Future<void>.value();
    }
    return refresh();
  }

  Future<void> refresh() => _reloadWorkspace(trigger: 'refresh');

  void selectRange(HealthObservationRange range) {
    final currentState = state.retainedLoadedState;
    if (currentState == null || currentState.range == range) {
      return;
    }

    _reloadWorkspace(trigger: 'selectRange', range: range);
  }

  void selectObservationCategory(ObservationKind? kind) {
    final currentState = state.retainedLoadedState;
    if (currentState == null ||
        currentState.observationSelection.selectedKind == kind) {
      return;
    }

    _reloadWorkspace(
      trigger: 'selectObservationCategory',
      kind: kind,
      hasExplicitKind: true,
    );
  }

  Future<void> createObservation(HealthObservationInput input) => _runMutation(
    actionName: 'createObservation',
    action: () => _observationsRepository.createObservation(input),
  );

  Future<void> updateObservation(HealthObservationInput input) => _runMutation(
    actionName: 'updateObservation',
    action: () => _observationsRepository.updateObservation(input),
  );

  Future<void> deleteObservation(ObservationSummary observation) =>
      _runMutation(
        actionName: 'deleteObservation',
        action: () => _observationsRepository.deleteObservation(observation),
      );

  Future<void> openSettings() async {
    final preferredObservationKind = state.selectedObservationKind;
    final range =
        state.retainedLoadedState?.range ?? HealthObservationRange.lastMonth;
    _emitLoading();

    final opened = await _observationsRepository.openSettings();
    if (!opened) {
      _emitMessageError('Unable to open Health Connect on this device.');
      return;
    }

    await _reloadWorkspace(
      trigger: 'openSettings',
      preferredObservationKind: preferredObservationKind,
      range: range,
    );
  }

  Future<void> _runMutation({
    required String actionName,
    required Future<void> Function() action,
  }) async {
    final nextPreferredObservationKind = state.selectedObservationKind;
    final range =
        state.retainedLoadedState?.range ?? HealthObservationRange.lastMonth;
    _emitLoading();

    try {
      await action();
    } catch (error, stackTrace) {
      logger.e(
        'ObservationsBloc.$actionName failed',
        error: error,
        stackTrace: stackTrace,
      );
      _emitError(
        error,
        stackTrace: stackTrace,
        message: _mutationErrorMessage(actionName),
      );
      return;
    }

    await _reloadWorkspace(
      trigger: actionName,
      preferredObservationKind: nextPreferredObservationKind,
      range: range,
    );
  }

  Future<void> _reloadWorkspace({
    required String trigger,
    ObservationKind? kind,
    bool hasExplicitKind = false,
    HealthObservationRange? range,
    ObservationKind? preferredObservationKind,
  }) async {
    final nextPreferredObservationKind = hasExplicitKind
        ? kind
        : preferredObservationKind ?? state.selectedObservationKind;
    final nextRange =
        range ??
        state.retainedLoadedState?.range ??
        HealthObservationRange.lastMonth;

    logger.d('ObservationsBloc.reloadWorkspace started: trigger=$trigger');
    _emitLoading();

    late final HealthObservationPage page;

    try {
      page = await _observationsRepository.readObservationRange(
        kind: nextPreferredObservationKind,
        range: nextRange,
      );
    } catch (error, stackTrace) {
      logger.e(
        'ObservationsBloc.reloadWorkspace failed: trigger=$trigger',
        error: error,
        stackTrace: stackTrace,
      );
      _emitError(
        error,
        stackTrace: stackTrace,
        message: _loadErrorMessage(error),
      );
      return;
    }

    emit(
      ObservationsState.loaded(
        availability: page.availability,
        range: nextRange,
        snapshot: HealthSnapshot(
          fhirVersion: page.fhirVersion,
          lastSyncedAt: page.lastSyncedAt,
          observations: page.observations,
        ),
        observationSelection: page.observations.toHealthObservationSelection(
          selectedKind: nextPreferredObservationKind,
        ),
      ),
    );
  }

  void _emitLoading() =>
      emit(ObservationsState.loading(previous: state.retainedLoadedState));

  void _emitMessageError(String message) => emit(
    ObservationsState.error(
      errorInfo: ErrorInfo(message: message),
      previous: state.retainedLoadedState,
    ),
  );

  void _emitError(
    Object error, {
    required StackTrace stackTrace,
    required String message,
  }) => emit(
    ObservationsState.error(
      errorInfo: ErrorInfo.from(
        error,
        message: message,
        stackTrace: stackTrace,
      ),
      previous: state.retainedLoadedState,
    ),
  );

  String _loadErrorMessage(Object error) {
    if (error is UnsupportedError) {
      return 'Health Connect is not available on this device.';
    }
    return 'Unable to refresh observations right now.';
  }

  String _mutationErrorMessage(String actionName) => switch (actionName) {
    'createObservation' => 'Unable to create the observation.',
    'updateObservation' => 'Unable to update the observation.',
    'deleteObservation' => 'Unable to delete the observation.',
    _ => 'Unable to update observations right now.',
  };
}
