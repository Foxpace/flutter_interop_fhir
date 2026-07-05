// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_interop_fhir/di/app_module.dart' as _i798;
import 'package:flutter_interop_fhir/onboarding/bloc/onboarding_bloc.dart'
    as _i241;
import 'package:flutter_interop_fhir/workspace/observations/bloc/observations_bloc.dart'
    as _i924;
import 'package:flutter_interop_fhir/workspace/observations/repo/observations_repository.dart'
    as _i143;
import 'package:flutter_interop_fhir/workspace/patient/bloc/patient_bloc.dart'
    as _i948;
import 'package:flutter_interop_fhir/workspace/patient/repo/patient_repository.dart'
    as _i853;
import 'package:flutter_interop_fhir/workspace/repo/health_connect_repository.dart'
    as _i1027;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:logger/logger.dart' as _i974;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    gh.lazySingleton<_i974.Logger>(() => appModule.logger);
    gh.lazySingleton<_i1027.HealthConnectRepository>(
      () => appModule.healthConnectRepository,
    );
    gh.factory<_i241.OnboardingBloc>(
      () => _i241.OnboardingBloc(
        healthConnectRepository: gh<_i1027.HealthConnectRepository>(),
      ),
    );
    gh.lazySingleton<_i853.PatientRepository>(
      () => _i853.HealthConnectPatientRepository(
        gh<_i1027.HealthConnectRepository>(),
      ),
    );
    gh.lazySingleton<_i143.ObservationsRepository>(
      () => _i143.HealthConnectObservationsRepository(
        gh<_i1027.HealthConnectRepository>(),
      ),
    );
    gh.factory<_i948.PatientBloc>(
      () => _i948.PatientBloc(patientRepository: gh<_i853.PatientRepository>()),
    );
    gh.factory<_i924.ObservationsBloc>(
      () => _i924.ObservationsBloc(
        observationsRepository: gh<_i143.ObservationsRepository>(),
      ),
    );
    return this;
  }
}

class _$AppModule extends _i798.AppModule {}
