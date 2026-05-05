// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_availability.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HealthAvailability _$HealthAvailabilityFromJson(Map<String, dynamic> json) =>
    _HealthAvailability(
      status:
          $enumDecodeNullable(_$HealthRuntimeStatusEnumMap, json['status']) ??
          HealthRuntimeStatus.unsupported,
      access:
          $enumDecodeNullable(_$HealthAccessLevelEnumMap, json['access']) ??
          HealthAccessLevel.none,
      platformMessage: json['platformMessage'] as String? ?? '',
    );

Map<String, dynamic> _$HealthAvailabilityToJson(_HealthAvailability instance) =>
    <String, dynamic>{
      'status': _$HealthRuntimeStatusEnumMap[instance.status]!,
      'access': _$HealthAccessLevelEnumMap[instance.access]!,
      'platformMessage': instance.platformMessage,
    };

const _$HealthRuntimeStatusEnumMap = {
  HealthRuntimeStatus.unsupported: 'unsupported',
  HealthRuntimeStatus.bridgeDetached: 'bridgeDetached',
  HealthRuntimeStatus.sdkUnavailable: 'sdkUnavailable',
  HealthRuntimeStatus.providerUpdateRequired: 'providerUpdateRequired',
  HealthRuntimeStatus.ready: 'ready',
};

const _$HealthAccessLevelEnumMap = {
  HealthAccessLevel.none: 'none',
  HealthAccessLevel.fitness: 'fitness',
  HealthAccessLevel.medical: 'medical',
  HealthAccessLevel.full: 'full',
};
