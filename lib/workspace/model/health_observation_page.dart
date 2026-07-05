import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_interop_fhir/workspace/model/health_availability.dart';
import 'package:flutter_interop_fhir/workspace/observations/model/observation_summary.dart';

part 'health_observation_page.freezed.dart';
part 'health_observation_page.g.dart';

enum HealthObservationRange {
  lastWeek(days: 7, label: '7 days'),
  lastMonth(days: 30, label: '1 month'),
  lastThreeMonths(days: 90, label: '3 months');

  const HealthObservationRange({required this.days, required this.label});

  final int days;
  final String label;

  DateTime startAt(DateTime endAt) => endAt.subtract(Duration(days: days));
}

@freezed
abstract class HealthObservationPage with _$HealthObservationPage {
  const factory HealthObservationPage({
    required HealthAvailability availability,
    required String fhirVersion,
    required DateTime lastSyncedAt,
    @Default(<ObservationSummary>[]) List<ObservationSummary> observations,
  }) = _HealthObservationPage;

  factory HealthObservationPage.fromJson(Map<String, dynamic> json) =>
      _$HealthObservationPageFromJson(json);
}
