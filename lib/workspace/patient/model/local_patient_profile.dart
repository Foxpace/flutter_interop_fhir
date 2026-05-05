import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:flutter_interop_fhir/workspace/model/bridge/bridge_record_item.dart';
import 'package:flutter_interop_fhir/workspace/patient/model/fhir/fhir_allergy_intolerance_resource.dart';
import 'package:flutter_interop_fhir/workspace/patient/model/fhir/fhir_medication_statement_resource.dart';
import 'package:flutter_interop_fhir/workspace/patient/model/fhir/fhir_patient_resource.dart';
import 'package:flutter_interop_fhir/workspace/patient/model/patient_summary.dart';

part 'local_patient_profile.freezed.dart';
part 'local_patient_profile.g.dart';

@freezed
abstract class LocalPatientProfile with _$LocalPatientProfile {
  const LocalPatientProfile._();

  const factory LocalPatientProfile({
    required String id,
    required String displayName,
    required DateTime updatedAt,
    String? dataSourceId,
    String? patientResourceId,
    String? gender,
    String? birthDate,
    @Default(<String>[]) List<String> allergyResourceIds,
    @Default(<String>[]) List<String> medicationResourceIds,
    @Default(<String>[]) List<String> allergies,
    @Default(<String>[]) List<String> medications,
  }) = _LocalPatientProfile;

  factory LocalPatientProfile.fromJson(Map<String, dynamic> json) =>
      _$LocalPatientProfileFromJson(json);

  factory LocalPatientProfile.empty({String? id}) => LocalPatientProfile(
    id: id ?? _generateId(),
    displayName: '',
    updatedAt: DateTime.now(),
  );

  factory LocalPatientProfile.fromPatientSummary(
    PatientSummary patient, {
    LocalPatientProfile? existing,
  }) => LocalPatientProfile(
    id: existing?.id ?? patient.id,
    dataSourceId: existing?.dataSourceId,
    patientResourceId: existing?.patientResourceId,
    displayName: existing?.displayName.isNotEmpty == true
        ? existing!.displayName
        : patient.displayName,
    gender: existing?.gender ?? patient.gender,
    birthDate: existing?.birthDate ?? patient.birthDate,
    allergyResourceIds: existing?.allergyResourceIds ?? const [],
    medicationResourceIds: existing?.medicationResourceIds ?? const [],
    allergies: existing?.allergies ?? const [],
    medications: existing?.medications ?? const [],
    updatedAt: existing?.updatedAt ?? DateTime.now(),
  ).normalized();

  factory LocalPatientProfile.fromHealthConnect({
    required BridgeRecordItem? patient,
    required List<BridgeRecordItem> allergies,
    required List<BridgeRecordItem> medications,
  }) {
    final patientResource = _parsePatient(patient);
    final allergyResources = allergies
        .map(_parseAllergy)
        .whereType<_ProfileEntry>()
        .toList(growable: false);
    final medicationResources = medications
        .map(_parseMedication)
        .whereType<_ProfileEntry>()
        .toList(growable: false);
    final fallbackPatientId =
        allergyResources.firstOrNull?.patientId ??
        medicationResources.firstOrNull?.patientId;

    return LocalPatientProfile(
      id: patientResource?.id ?? fallbackPatientId ?? _generateId(),
      displayName: patientResource?.displayName ?? '',
      updatedAt: DateTime.now(),
      dataSourceId: patient?.dataSourceId,
      patientResourceId: patient?.fhirResourceId,
      gender: patientResource?.gender,
      birthDate: patientResource?.birthDate,
      allergyResourceIds: allergies
          .map((item) => item.fhirResourceId)
          .whereType<String>()
          .toList(growable: false),
      medicationResourceIds: medications
          .map((item) => item.fhirResourceId)
          .whereType<String>()
          .toList(growable: false),
      allergies: allergyResources
          .map((item) => item.label)
          .toList(growable: false),
      medications: medicationResources
          .map((item) => item.label)
          .toList(growable: false),
    ).normalized();
  }

  String get displayNameText =>
      displayName.isEmpty ? 'Profile not set yet' : displayName;

  String get genderText => gender ?? 'Unknown';

  String get birthDateText => birthDate ?? 'Unknown';

  int get fhirResourceCount =>
      1 + allergyResourceJsons.length + medicationResourceJsons.length;

  bool get hasStoredResources =>
      patientResourceId != null ||
      allergyResourceIds.isNotEmpty ||
      medicationResourceIds.isNotEmpty;

  LocalPatientProfile normalized() => copyWith(
    displayName: displayName.trim(),
    gender: _cleanNullable(gender),
    birthDate: _cleanNullable(birthDate),
    allergyResourceIds: _cleanList(allergyResourceIds),
    medicationResourceIds: _cleanList(medicationResourceIds),
    allergies: _cleanList(allergies),
    medications: _cleanList(medications),
  );

  PatientSummary toPatientSummary() => PatientSummary(
    id: id,
    displayName: displayNameText,
    gender: gender,
    birthDate: birthDate,
  );

  String get patientResourceJson => jsonEncode(
    _sanitizeFhirResource(
      FhirPatientResource(
        resourceType: 'Patient',
        id: id,
        gender: gender,
        birthDate: birthDate,
        name: [FhirHumanName(text: displayNameText)],
      ).toJson(),
    ),
  );

  List<String> get allergyResourceJsons => allergies
      .asMap()
      .entries
      .map(
        (entry) => jsonEncode(
          _sanitizeFhirResource(
            FhirAllergyIntoleranceResource(
              resourceType: 'AllergyIntolerance',
              id: '$id-allergy-${entry.key + 1}',
              patient: FhirPatientReference(reference: 'Patient/$id'),
              code: FhirPlainCodeableConcept(text: entry.value),
              recordedDate: updatedAt.toIso8601String(),
            ).toJson(),
          ),
        ),
      )
      .toList(growable: false);

  List<String> get medicationResourceJsons => medications
      .asMap()
      .entries
      .map(
        (entry) => jsonEncode(
          _sanitizeFhirResource(
            FhirMedicationStatementResource(
              resourceType: 'MedicationStatement',
              id: '$id-medication-${entry.key + 1}',
              subject: FhirMedicationReference(reference: 'Patient/$id'),
              medicationCodeableConcept: FhirMedicationCodeableConcept(
                text: entry.value,
              ),
              status: 'active',
              dateAsserted: updatedAt.toIso8601String(),
            ).toJson(),
          ),
        ),
      )
      .toList(growable: false);
}

FhirPatientResource? _parsePatient(BridgeRecordItem? item) {
  final data = item?.data;
  if (data == null || data.isEmpty) {
    return null;
  }
  return FhirPatientResource.fromJson(jsonDecode(data) as Map<String, dynamic>);
}

_ProfileEntry? _parseAllergy(BridgeRecordItem item) {
  final data = item.data;
  if (data == null || data.isEmpty) {
    return null;
  }

  final resource = FhirAllergyIntoleranceResource.fromJson(
    jsonDecode(data) as Map<String, dynamic>,
  );
  return _ProfileEntry(
    label: resource.code.text,
    patientId: resource.patient.reference.split('/').last,
  );
}

_ProfileEntry? _parseMedication(BridgeRecordItem item) {
  final data = item.data;
  if (data == null || data.isEmpty) {
    return null;
  }

  final resource = FhirMedicationStatementResource.fromJson(
    jsonDecode(data) as Map<String, dynamic>,
  );
  return _ProfileEntry(
    label: resource.medicationCodeableConcept.text,
    patientId: resource.subject.reference.split('/').last,
  );
}

final class _ProfileEntry {
  const _ProfileEntry({required this.label, required this.patientId});

  final String label;
  final String patientId;
}

List<String> _cleanList(List<String> source) => source
    .map((item) => item.trim())
    .where((item) => item.isNotEmpty)
    .toSet()
    .toList(growable: false);

String? _cleanNullable(String? value) {
  final normalized = value?.trim();
  return normalized == null || normalized.isEmpty ? null : normalized;
}

String _generateId() =>
    'local-patient-${DateTime.now().millisecondsSinceEpoch}';

Map<String, dynamic> _sanitizeFhirResource(Map<String, dynamic> value) =>
    (_sanitizeFhirValue(value) as Map<Object?, Object?>)
        .cast<String, dynamic>();

Object? _sanitizeFhirValue(Object? value) {
  if (value == null) {
    return null;
  }

  if (value is Map) {
    final sanitized = <String, dynamic>{};
    for (final entry in value.entries) {
      final child = _sanitizeFhirValue(entry.value);
      if (child == null) {
        continue;
      }
      if (child is List && child.isEmpty) {
        continue;
      }
      if (child is Map && child.isEmpty) {
        continue;
      }
      sanitized[entry.key.toString()] = child;
    }
    return sanitized;
  }

  if (value is List) {
    return value
        .map(_sanitizeFhirValue)
        .where((item) => item != null)
        .where((item) => item is! List || item.isNotEmpty)
        .where((item) => item is! Map || item.isNotEmpty)
        .toList(growable: false);
  }

  return value;
}
