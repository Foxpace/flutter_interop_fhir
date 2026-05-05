import 'package:flutter_interop_fhir/workspace/model/health_availability.dart';

extension HealthAvailabilityLabels on HealthAvailability {
  String get sdkLabelText => switch (status) {
    HealthRuntimeStatus.unsupported => 'Platform unsupported',
    HealthRuntimeStatus.bridgeDetached => 'Bridge unavailable',
    HealthRuntimeStatus.providerUpdateRequired => 'Provider update required',
    HealthRuntimeStatus.ready => 'SDK available',
    HealthRuntimeStatus.sdkUnavailable => 'SDK unavailable',
  };

  String get permissionsLabelText {
    if (!sdkAvailable) {
      return 'Permissions unavailable';
    }

    return switch (access) {
      HealthAccessLevel.full => 'Medical + fit access granted',
      HealthAccessLevel.medical => 'Medical access granted',
      HealthAccessLevel.fitness => 'Fit access granted',
      HealthAccessLevel.none => 'Permissions required',
    };
  }

  String get accessLabelText => switch (access) {
    HealthAccessLevel.full => 'Medical + fit',
    HealthAccessLevel.medical => 'Medical',
    HealthAccessLevel.fitness => 'Fit',
    HealthAccessLevel.none => 'No access',
  };

  String get summaryText {
    if (!platformSupported) {
      return platformMessage.isNotEmpty
          ? platformMessage
          : 'This platform is not supported.';
    }
    if (!attached) {
      return 'Flutter activity is not attached to the native bridge yet.';
    }
    if (!sdkAvailable) {
      return sdkLabelText;
    }
    if (canSyncMedicalData && canSyncFitnessData) {
      return 'Health Connect medical records and fit records are ready to read.';
    }
    if (canSyncMedicalData) {
      return 'Health Connect medical records are ready to read.';
    }
    if (canSyncFitnessData) {
      return 'Fit records are ready to read.';
    }
    if (!canSyncAnyData) {
      return 'Required Health Connect permissions are not granted yet.';
    }
    return 'Health Connect data is ready to read.';
  }

  String get debugSummaryText => summaryText;
}
