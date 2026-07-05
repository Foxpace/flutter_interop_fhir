import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

part 'observations_state.freezed.dart';

@freezed
sealed class ObservationsState with _$ObservationsState {
  const ObservationsState._();

  ObservationsStateLoaded? get retainedLoadedState => switch (this) {
    final ObservationsStateLoaded loaded => loaded,
    ObservationsStateLoading(:final previous) => previous,
    ObservationsStateError(:final previous) => previous,
    _ => null,
  };

  bool get isLoading => this is ObservationsStateLoading;

  ErrorInfo? get transientError => switch (this) {
    ObservationsStateError(:final errorInfo) => errorInfo,
    _ => null,
  };

  ObservationKind? get selectedObservationKind =>
      retainedLoadedState?.observationSelection.selectedKind;

  const factory ObservationsState.initial() = ObservationsStateInitial;

  const factory ObservationsState.loading({ObservationsStateLoaded? previous}) =
      ObservationsStateLoading;

  const factory ObservationsState.loaded({
    required HealthAvailability availability,
    @Default(HealthObservationRange.lastMonth) HealthObservationRange range,
    @Default(HealthObservationSelection())
    HealthObservationSelection observationSelection,
    HealthSnapshot? snapshot,
  }) = ObservationsStateLoaded;

  const factory ObservationsState.error({
    required ErrorInfo errorInfo,
    ObservationsStateLoaded? previous,
  }) = ObservationsStateError;
}
