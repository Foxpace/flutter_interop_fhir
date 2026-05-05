import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

part 'observation_editor_state.freezed.dart';

@freezed
abstract class ObservationEditorState with _$ObservationEditorState {
  const ObservationEditorState._();

  const factory ObservationEditorState({
    required HealthObservationRecordType selectedType,
    required DateTime effectiveAt,
    required DateTime startAt,
    required DateTime endAt,
    String? errorText,
  }) = _ObservationEditorState;

  bool get needsSecondaryValue =>
      selectedType == HealthObservationRecordType.bloodPressure;

  bool get needsTimeRange => switch (selectedType) {
    HealthObservationRecordType.steps => true,
    HealthObservationRecordType.heartRate => true,
    _ => false,
  };
}
