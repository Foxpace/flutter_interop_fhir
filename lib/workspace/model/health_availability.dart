import 'package:freezed_annotation/freezed_annotation.dart';

part 'health_availability.freezed.dart';
part 'health_availability.g.dart';

enum HealthRuntimeStatus {
  unsupported,
  bridgeDetached,
  sdkUnavailable,
  providerUpdateRequired,
  ready,
}

enum HealthAccessLevel { none, fitness, medical, full }

@freezed
abstract class HealthAvailability with _$HealthAvailability {
  const HealthAvailability._();

  const factory HealthAvailability({
    @Default(HealthRuntimeStatus.unsupported) HealthRuntimeStatus status,
    @Default(HealthAccessLevel.none) HealthAccessLevel access,
    @Default('') String platformMessage,
  }) = _HealthAvailability;

  factory HealthAvailability.fromJson(Map<String, dynamic> json) =>
      _$HealthAvailabilityFromJson(json);

  factory HealthAvailability.unsupported(String message) => HealthAvailability(
    status: HealthRuntimeStatus.unsupported,
    platformMessage: message,
  );

  bool get platformSupported => status != HealthRuntimeStatus.unsupported;

  bool get attached => switch (status) {
    HealthRuntimeStatus.unsupported => false,
    HealthRuntimeStatus.bridgeDetached => false,
    _ => true,
  };

  bool get sdkAvailable => status == HealthRuntimeStatus.ready;

  bool get canSyncMedicalData =>
      access == HealthAccessLevel.medical || access == HealthAccessLevel.full;

  bool get canSyncFitnessData =>
      access == HealthAccessLevel.fitness || access == HealthAccessLevel.full;

  bool get canSyncAnyData => canSyncMedicalData || canSyncFitnessData;
}
