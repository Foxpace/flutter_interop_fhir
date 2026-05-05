// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_workspace.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HealthWorkspace _$HealthWorkspaceFromJson(Map<String, dynamic> json) =>
    _HealthWorkspace(
      availability: HealthAvailability.fromJson(
        json['availability'] as Map<String, dynamic>,
      ),
      profiles:
          (json['profiles'] as List<dynamic>?)
              ?.map(
                (e) => LocalPatientProfile.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <LocalPatientProfile>[],
      snapshot: json['snapshot'] == null
          ? null
          : HealthSnapshot.fromJson(json['snapshot'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HealthWorkspaceToJson(_HealthWorkspace instance) =>
    <String, dynamic>{
      'availability': instance.availability.toJson(),
      'profiles': instance.profiles.map((e) => e.toJson()).toList(),
      'snapshot': instance.snapshot?.toJson(),
    };
