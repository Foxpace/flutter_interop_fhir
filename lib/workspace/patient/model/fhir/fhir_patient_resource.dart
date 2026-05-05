import 'package:freezed_annotation/freezed_annotation.dart';

part 'fhir_patient_resource.freezed.dart';
part 'fhir_patient_resource.g.dart';

@freezed
abstract class FhirPatientResource with _$FhirPatientResource {
  const FhirPatientResource._();

  const factory FhirPatientResource({
    required String resourceType,
    String? id,
    String? gender,
    String? birthDate,
    @Default(<FhirHumanName>[]) List<FhirHumanName> name,
  }) = _FhirPatientResource;

  factory FhirPatientResource.fromJson(Map<String, dynamic> json) =>
      _$FhirPatientResourceFromJson(json);

  String get displayName {
    if (name.isEmpty) {
      return 'Unknown patient';
    }

    final first = name.first;
    if (first.text != null && first.text!.isNotEmpty) {
      return first.text!;
    }

    final given = first.given.join(' ').trim();
    final family = first.family ?? '';
    final combined = '$given $family'.trim();
    return combined.isEmpty ? 'Unknown patient' : combined;
  }
}

@freezed
abstract class FhirHumanName with _$FhirHumanName {
  const factory FhirHumanName({
    String? text,
    @Default(<String>[]) List<String> given,
    String? family,
  }) = _FhirHumanName;

  factory FhirHumanName.fromJson(Map<String, dynamic> json) =>
      _$FhirHumanNameFromJson(json);
}
