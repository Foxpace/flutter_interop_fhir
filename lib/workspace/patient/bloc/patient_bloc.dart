import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:flutter_interop_fhir/di/logger_mixin.dart';
import 'package:flutter_interop_fhir/workspace/bloc/health_bloc_extensions.dart';
import 'package:flutter_interop_fhir/workspace/patient/bloc/patient_state.dart';
import 'package:flutter_interop_fhir/workspace/patient/repo/patient_repository.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

@injectable
class PatientBloc extends Cubit<PatientState> with LoggerMixin {
  PatientBloc({required PatientRepository patientRepository})
    : _patientRepository = patientRepository,
      super(const PatientState.initial());

  final PatientRepository _patientRepository;

  Future<void> initialLoad() {
    if (state is! PatientStateInitial) {
      return Future<void>.value();
    }
    return refresh();
  }

  Future<void> refresh() => _reloadWorkspace(trigger: 'refresh');

  void selectPatient(String patientId) {
    final currentState = state.retainedLoadedState;
    if (currentState == null) {
      return;
    }

    final nextPatientId = _resolveSelectedPatientId(
      preferredPatientId: patientId,
      profiles: currentState.profiles,
      snapshot: currentState.snapshot,
    );
    if (nextPatientId == null ||
        nextPatientId == currentState.selectedPatientId) {
      return;
    }

    final nextSnapshot = _bindSnapshotToPatient(
      currentState.snapshot,
      selectedPatientId: nextPatientId,
    );

    emit(
      currentState.copyWith(
        patientSelection: currentState.profiles.toHealthPatientSelection(
          snapshot: nextSnapshot,
          selectedPatientId: nextPatientId,
        ),
        snapshot: nextSnapshot,
      ),
    );
  }

  Future<void> saveProfile(LocalPatientProfile profile) => _runMutation(
    actionName: 'saveProfile',
    preferredPatientId: profile.id,
    action: () => _patientRepository.saveProfile(profile),
  );

  Future<void> deleteProfile(LocalPatientProfile profile) {
    final preferredPatientId = state.selectedPatientId == profile.id
        ? null
        : state.selectedPatientId;

    return _runMutation(
      actionName: 'deleteProfile',
      preferredPatientId: preferredPatientId,
      action: () => _patientRepository.deleteProfile(profile),
    );
  }

  Future<void> openSettings() async {
    final preferredPatientId = state.selectedPatientId;
    _emitLoading();

    final opened = await _patientRepository.openSettings();
    if (!opened) {
      _emitMessageError('Unable to open Health Connect on this device.');
      return;
    }

    await _reloadWorkspace(
      trigger: 'openSettings',
      preferredPatientId: preferredPatientId,
    );
  }

  Future<void> _runMutation({
    required String actionName,
    required Future<void> Function() action,
    String? preferredPatientId,
  }) async {
    final nextPreferredPatientId =
        preferredPatientId ?? state.selectedPatientId;

    _emitLoading();

    try {
      await action();
    } catch (error, stackTrace) {
      logger.e(
        'PatientBloc.$actionName failed',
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
      preferredPatientId: nextPreferredPatientId,
    );
  }

  Future<void> _reloadWorkspace({
    required String trigger,
    String? preferredPatientId,
  }) async {
    final nextPreferredPatientId =
        preferredPatientId ?? state.selectedPatientId;

    logger.d('PatientBloc.reloadWorkspace started: trigger=$trigger');
    _emitLoading();

    late final HealthWorkspace workspace;

    try {
      workspace = await _patientRepository.readWorkspace();
    } catch (error, stackTrace) {
      logger.e(
        'PatientBloc.reloadWorkspace failed: trigger=$trigger',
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
      _buildStateFromWorkspace(
        workspace,
        preferredPatientId: nextPreferredPatientId,
      ),
    );
  }

  PatientState _buildStateFromWorkspace(
    HealthWorkspace workspace, {
    required String? preferredPatientId,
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

    return PatientState.loaded(
      availability: workspace.availability,
      profiles: workspace.profiles,
      patientSelection: workspace.profiles.toHealthPatientSelection(
        snapshot: boundSnapshot,
        selectedPatientId: selectedPatientId,
      ),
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

  void _emitLoading() =>
      emit(PatientState.loading(previous: state.retainedLoadedState));

  void _emitMessageError(String message) => emit(
    PatientState.error(
      errorInfo: ErrorInfo(message: message),
      previous: state.retainedLoadedState,
    ),
  );

  void _emitError(
    Object error, {
    required StackTrace stackTrace,
    required String message,
  }) => emit(
    PatientState.error(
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
    return 'Unable to refresh patient data right now.';
  }

  String _mutationErrorMessage(String actionName) => switch (actionName) {
    'saveProfile' => 'Unable to save the patient profile.',
    'deleteProfile' => 'Unable to delete the patient profile.',
    _ => 'Unable to update the patient profile right now.',
  };
}
