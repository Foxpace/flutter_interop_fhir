import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:flutter_interop_fhir/di/logger_mixin.dart';
import 'package:flutter_interop_fhir/workspace/bloc/health_bloc_extensions.dart';
import 'package:flutter_interop_fhir/workspace/bloc/health_state.dart';
import 'package:flutter_interop_fhir/workspace/repo/health_connect_repository.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

@injectable
class HealthBloc extends Cubit<HealthState> with LoggerMixin {
  HealthBloc({required HealthConnectRepository healthConnectRepository})
    : _healthConnectRepository = healthConnectRepository,
      super(const HealthState.initial());

  final HealthConnectRepository _healthConnectRepository;

  Future<void> initialLoad() {
    logger.d('HealthBloc.initialLoad started');
    return _reloadWorkspace(trigger: 'initialLoad');
  }

  Future<void> refresh() {
    logger.d('HealthBloc.refresh started');
    return _reloadWorkspace(trigger: 'refresh');
  }

  void selectPatient(String patientId) {
    logger.d('HealthBloc.selectPatient started: patientId=$patientId');

    final currentState = state;

    if (currentState is! HealthStateLoaded) {
      logger.i('HealthBloc.selectPatient ignored: state is not loaded');
      return;
    }

    final nextPatientId = _resolveSelectedPatientId(
      preferredPatientId: patientId,
      profiles: currentState.profiles,
      snapshot: currentState.snapshot,
    );
    if (nextPatientId == null ||
        nextPatientId == currentState.selectedPatientId) {
      logger.i(
        'HealthBloc.selectPatient ignored: patientId=$patientId '
        'resolvedPatientId=$nextPatientId',
      );
      return;
    }

    final nextSnapshot = _bindSnapshotToPatient(
      currentState.snapshot,
      selectedPatientId: nextPatientId,
    );

    logger.i('HealthBloc.selectPatient completed: patientId=$nextPatientId');

    emit(
      currentState.copyWith(
        patientSelection: currentState.profiles.toHealthPatientSelection(
          snapshot: nextSnapshot,
          selectedPatientId: nextPatientId,
        ),
        observationSelection: (nextSnapshot?.observations)
            .toHealthObservationSelection(
              selectedKind: currentState.selectedObservationKind,
            ),
        snapshot: nextSnapshot,
      ),
    );
  }

  void selectObservationCategory(ObservationKind? kind) {
    logger.d('HealthBloc.selectObservationCategory started: kind=$kind');

    final currentState = state;

    if (currentState is! HealthStateLoaded) {
      logger.i(
        'HealthBloc.selectObservationCategory ignored: state is not loaded',
      );
      return;
    }

    if (currentState.observationSelection.selectedKind == kind) {
      logger.i('HealthBloc.selectObservationCategory ignored: kind unchanged');
      return;
    }

    logger.i('HealthBloc.selectObservationCategory completed: kind=$kind');

    emit(
      currentState.copyWith(
        observationSelection: (currentState.snapshot?.observations)
            .toHealthObservationSelection(selectedKind: kind),
      ),
    );
  }

  Future<void> requestPermissions() async {
    logger.d('HealthBloc.requestPermissions started');

    final preferredPatientId = state.selectedPatientId;
    final preferredObservationKind = state.selectedObservationKind;

    _emitLoading();

    final opened = await _healthConnectRepository.requestPermissions();

    if (!opened) {
      logger.i('HealthBloc.requestPermissions did not open permissions');
      _emitMessageError('Unable to open the Health Connect permission dialog.');
      return;
    }

    logger.i('HealthBloc.requestPermissions completed');

    await _reloadWorkspace(
      trigger: 'requestPermissions',
      preferredPatientId: preferredPatientId,
      preferredObservationKind: preferredObservationKind,
    );
  }

  Future<void> saveProfile(LocalPatientProfile profile) {
    logger.d(
      'HealthBloc.saveProfile started: '
      'profileId=${profile.id} displayName=${profile.displayNameText}',
    );
    return _runLoadingMutation(
      actionName: 'saveProfile',
      details: 'profileId=${profile.id}',
      preferredPatientId: profile.id,
      action: () => _healthConnectRepository.upsertProfile(profile),
    );
  }

  Future<void> deleteProfile(LocalPatientProfile profile) {
    final preferredPatientId = state.selectedPatientId == profile.id
        ? null
        : state.selectedPatientId;

    logger.d('HealthBloc.deleteProfile started: profileId=${profile.id}');

    return _runLoadingMutation(
      actionName: 'deleteProfile',
      details: 'profileId=${profile.id}',
      preferredPatientId: preferredPatientId,
      action: () => _healthConnectRepository.deleteProfile(profile),
    );
  }

  Future<void> createObservation(HealthObservationInput input) =>
      _runLoadingMutation(
        actionName: 'createObservation',
        details: 'type=${input.type.name}',
        action: () => _healthConnectRepository.createObservation(input),
      );

  Future<void> updateObservation(HealthObservationInput input) =>
      _runLoadingMutation(
        actionName: 'updateObservation',
        details: 'type=${input.type.name} recordId=${input.recordId}',
        action: () => _healthConnectRepository.updateObservation(input),
      );

  Future<void> deleteObservation(
    ObservationSummary observation,
  ) => _runLoadingMutation(
    actionName: 'deleteObservation',
    details:
        'observationId=${observation.id} kind=${observation.kind.wireValue}',
    action: () => _healthConnectRepository.deleteObservation(observation),
  );

  Future<void> openSettings() async {
    logger.d('HealthBloc.openSettings started');

    final preferredPatientId = state.selectedPatientId;
    final preferredObservationKind = state.selectedObservationKind;

    _emitLoading();

    final opened = await _healthConnectRepository.openProviderSettings();

    if (!opened) {
      logger.i('HealthBloc.openSettings did not open provider settings');
      _emitMessageError('Unable to open Health Connect on this device.');
      return;
    }

    logger.i('HealthBloc.openSettings completed');

    await _reloadWorkspace(
      trigger: 'openSettings',
      preferredPatientId: preferredPatientId,
      preferredObservationKind: preferredObservationKind,
    );
  }

  Future<void> _reloadWorkspace({
    required String trigger,
    String? preferredPatientId,
    ObservationKind? preferredObservationKind,
  }) async {
    final nextPreferredPatientId =
        preferredPatientId ?? state.selectedPatientId;
    final nextPreferredObservationKind =
        preferredObservationKind ?? state.selectedObservationKind;

    logger.d('HealthBloc.reloadWorkspace started: trigger=$trigger');

    _emitLoading();

    late final HealthWorkspace workspace;

    try {
      workspace = await _healthConnectRepository.readWorkspace();
    } catch (error, stackTrace) {
      logger.e(
        'HealthBloc.reloadWorkspace failed: trigger=$trigger',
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

    final nextState = _buildStateFromWorkspace(
      workspace,
      preferredPatientId: nextPreferredPatientId,
      preferredObservationKind: nextPreferredObservationKind,
    );
    logger.i(
      'HealthBloc.reloadWorkspace completed: '
      'trigger=$trigger profiles=${workspace.profiles.length} '
      'snapshotPatients=${workspace.snapshot?.patients.length ?? 0} '
      'selectedPatientId=${nextState.selectedPatientId}',
    );

    emit(nextState);
  }

  Future<void> _runMutation({
    required String actionName,
    required Future<void> Function() action,
    String? details,
    String? preferredPatientId,
    ObservationKind? preferredObservationKind,
  }) async {
    logger.d('HealthBloc.$actionName started${_formatLogDetails(details)}');

    try {
      await action();
    } catch (error, stackTrace) {
      logger.e(
        'HealthBloc.$actionName failed${_formatLogDetails(details)}',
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

    logger.i('HealthBloc.$actionName completed${_formatLogDetails(details)}');

    await _reloadWorkspace(
      trigger: actionName,
      preferredPatientId: preferredPatientId,
      preferredObservationKind: preferredObservationKind,
    );
  }

  Future<void> _runLoadingMutation({
    required String actionName,
    required Future<void> Function() action,
    String? details,
    String? preferredPatientId,
    ObservationKind? preferredObservationKind,
  }) async {
    final nextPreferredPatientId =
        preferredPatientId ?? state.selectedPatientId;
    final nextPreferredObservationKind =
        preferredObservationKind ?? state.selectedObservationKind;

    _emitLoading();

    await _runMutation(
      actionName: actionName,
      details: details,
      preferredPatientId: nextPreferredPatientId,
      preferredObservationKind: nextPreferredObservationKind,
      action: action,
    );
  }

  String _formatLogDetails(String? details) =>
      details == null || details.isEmpty ? '' : ': $details';

  void _emitLoading() =>
      emit(HealthState.loading(previous: state.retainedLoadedState));

  void _emitMessageError(String message) => emit(
    HealthState.error(
      errorInfo: ErrorInfo(message: message),
      previous: state.retainedLoadedState,
    ),
  );

  void _emitError(
    Object error, {
    required StackTrace stackTrace,
    required String message,
  }) => emit(
    HealthState.error(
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

    return 'Unable to refresh Health Connect data right now.';
  }

  String _mutationErrorMessage(String actionName) => switch (actionName) {
    'saveProfile' => 'Unable to save the patient profile.',
    'deleteProfile' => 'Unable to delete the patient profile.',
    'createObservation' => 'Unable to create the observation.',
    'updateObservation' => 'Unable to update the observation.',
    'deleteObservation' => 'Unable to delete the observation.',
    _ => 'Unable to update Health Connect right now.',
  };

  HealthState _buildStateFromWorkspace(
    HealthWorkspace workspace, {
    required String? preferredPatientId,
    required ObservationKind? preferredObservationKind,
  }) {
    final selectedPatientId = _resolveSelectedPatientId(
      preferredPatientId: preferredPatientId,
      profiles: workspace.profiles,
      snapshot: workspace.snapshot,
    );
    final boundSnapshot = _bindSnapshotToPatient(
      workspace.snapshot,
      selectedPatientId: selectedPatientId,
    );

    return HealthState.loaded(
      availability: workspace.availability,
      profiles: workspace.profiles,
      patientSelection: workspace.profiles.toHealthPatientSelection(
        snapshot: boundSnapshot,
        selectedPatientId: selectedPatientId,
      ),
      observationSelection: (boundSnapshot?.observations)
          .toHealthObservationSelection(selectedKind: preferredObservationKind),
      snapshot: boundSnapshot,
    );
  }

  String? _resolveSelectedPatientId({
    required String? preferredPatientId,
    required List<LocalPatientProfile> profiles,
    required HealthSnapshot? snapshot,
  }) {
    final availablePatientIds = <String>{
      ...profiles.map((profile) => profile.id),
      ...?snapshot?.patients.map((patient) => patient.id),
    };

    if (preferredPatientId != null &&
        availablePatientIds.contains(preferredPatientId)) {
      return preferredPatientId;
    }

    if (profiles.isNotEmpty) {
      return profiles.first.id;
    }

    if (snapshot?.patients.isNotEmpty == true) {
      return snapshot!.patients.first.id;
    }

    return null;
  }

  HealthSnapshot? _bindSnapshotToPatient(
    HealthSnapshot? snapshot, {
    required String? selectedPatientId,
  }) => snapshot?.ensureFhirObservations(patientId: selectedPatientId);
}
