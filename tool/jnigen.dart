import 'dart:io';

import 'package:jnigen/jnigen.dart';

void main(List<String> args) {
  final packageRoot = Platform.script.resolve('../');
  final outputRoot = packageRoot.resolve('lib/native/health_connect_jni/');
  final sdkRoot =
      Platform.environment['ANDROID_SDK_ROOT'] ??
      Platform.environment['ANDROID_HOME'];

  if (sdkRoot == null || sdkRoot.isEmpty) {
    throw StateError(
      'Set ANDROID_SDK_ROOT or ANDROID_HOME before running jnigen.',
    );
  }

  _deleteEmptyGeneratedFiles(outputRoot);

  generateJniBindings(
    Config(
      outputConfig: OutputConfig(
        dartConfig: DartCodeOutputConfig(
          path: outputRoot,
          structure: OutputStructure.packageStructure,
        ),
      ),
      androidSdkConfig: AndroidSdkConfig(
        versions: [36, 35, 34, 31],
        sdkRoot: sdkRoot,
        addGradleDeps: true,
        androidExample: packageRoot.toFilePath(),
      ),
      summarizerOptions: SummarizerOptions(backend: SummarizerBackend.asm),
      sourcePath: [
        packageRoot.resolve('android/app/src/main/java'),
        packageRoot.resolve('android/app/src/main/kotlin'),
      ],
      classes: [
        'android.content.Context',
        'androidx.core.app.ActivityCompat',
        'androidx.activity.ComponentActivity',
        'androidx.health.connect.client.HealthConnectClient',
        'androidx.health.connect.client.HealthConnectFeatures',
        'androidx.health.connect.client.PermissionController',
        'androidx.health.connect.client.feature.ExperimentalPersonalHealthRecordApi',
        'androidx.health.connect.client.permission.HealthPermission',
        'androidx.health.connect.client.records.BloodGlucoseRecord',
        'androidx.health.connect.client.records.BloodPressureRecord',
        'androidx.health.connect.client.records.FhirResource',
        'androidx.health.connect.client.records.FhirVersion',
        'androidx.health.connect.client.records.HeartRateRecord',
        'androidx.health.connect.client.records.HeightRecord',
        'androidx.health.connect.client.records.MedicalDataSource',
        'androidx.health.connect.client.records.MedicalResource',
        'androidx.health.connect.client.records.MedicalResourceId',
        'androidx.health.connect.client.records.Record',
        'androidx.health.connect.client.records.StepsRecord',
        'androidx.health.connect.client.records.WeightRecord',
        'androidx.health.connect.client.records.metadata.DataOrigin',
        'androidx.health.connect.client.records.metadata.Metadata',
        'androidx.health.connect.client.request.CreateMedicalDataSourceRequest',
        'androidx.health.connect.client.request.DeleteMedicalResourcesRequest',
        'androidx.health.connect.client.request.GetMedicalDataSourcesRequest',
        'androidx.health.connect.client.request.ReadMedicalResourcesInitialRequest',
        'androidx.health.connect.client.request.ReadMedicalResourcesPageRequest',
        'androidx.health.connect.client.request.ReadMedicalResourcesRequest',
        'androidx.health.connect.client.request.ReadRecordsRequest',
        'androidx.health.connect.client.request.UpsertMedicalResourceRequest',
        'androidx.health.connect.client.response.ReadMedicalResourcesResponse',
        'androidx.health.connect.client.response.ReadRecordsResponse',
        'androidx.health.connect.client.time.TimeRangeFilter',
        'androidx.health.connect.client.units.BloodGlucose',
        'androidx.health.connect.client.units.Length',
        'androidx.health.connect.client.units.Mass',
        'androidx.health.connect.client.units.Pressure',
        'java.time.Instant',
        'java.time.ZoneOffset',
      ],
    ),
  );
}

void _deleteEmptyGeneratedFiles(Uri outputRoot) {
  final rootDirectory = Directory.fromUri(outputRoot);
  if (!rootDirectory.existsSync()) {
    return;
  }

  for (final entity in rootDirectory.listSync(recursive: true)) {
    if (entity is! File) {
      continue;
    }
    if (entity.lengthSync() == 0) {
      entity.deleteSync();
    }
  }
}
