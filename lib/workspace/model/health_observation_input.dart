import 'package:freezed_annotation/freezed_annotation.dart';

part 'health_observation_input.freezed.dart';
part 'health_observation_input.g.dart';

enum HealthObservationRecordType {
  steps,
  weight,
  height,
  bloodGlucose,
  bloodPressure,
  heartRate,
}

@freezed
abstract class HealthObservationInput with _$HealthObservationInput {
  const HealthObservationInput._();

  const factory HealthObservationInput({
    required HealthObservationRecordType type,
    required DateTime effectiveAt,
    required double primaryValue,
    String? recordId,
    DateTime? startAt,
    DateTime? endAt,
    double? secondaryValue,
  }) = _HealthObservationInput;

  factory HealthObservationInput.fromJson(Map<String, dynamic> json) =>
      _$HealthObservationInputFromJson(json);
}
