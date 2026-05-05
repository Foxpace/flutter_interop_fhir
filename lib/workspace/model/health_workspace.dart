import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_interop_fhir/workspace/model/health_availability.dart';
import 'package:flutter_interop_fhir/workspace/model/health_snapshot.dart';
import 'package:flutter_interop_fhir/workspace/patient/model/local_patient_profile.dart';

part 'health_workspace.freezed.dart';
part 'health_workspace.g.dart';

@freezed
abstract class HealthWorkspace with _$HealthWorkspace {
  const factory HealthWorkspace({
    required HealthAvailability availability,
    @Default(<LocalPatientProfile>[]) List<LocalPatientProfile> profiles,
    HealthSnapshot? snapshot,
  }) = _HealthWorkspace;

  factory HealthWorkspace.fromJson(Map<String, dynamic> json) =>
      _$HealthWorkspaceFromJson(json);
}
