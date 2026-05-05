import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import 'package:flutter_interop_fhir/di/logger_mixin.dart';
import 'package:flutter_interop_fhir/onboarding/bloc/onboarding_state.dart';
import 'package:flutter_interop_fhir/workspace/repo/health_connect_repository.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

@injectable
class OnboardingBloc extends Cubit<OnboardingState> with LoggerMixin {
  OnboardingBloc({required HealthConnectRepository healthConnectRepository})
    : _healthConnectRepository = healthConnectRepository,
      super(const OnboardingState.init());

  final HealthConnectRepository _healthConnectRepository;

  Future<void> load() {
    logger.d('OnboardingBloc.load started');
    return _reload(trigger: 'load');
  }

  Future<void> sync() {
    logger.d('OnboardingBloc.sync started');
    return _reload(trigger: 'sync');
  }

  Future<void> requestPermissions() async {
    logger.d('OnboardingBloc.requestPermissions started');

    emit(const OnboardingState.loading());

    final opened = await _healthConnectRepository.requestPermissions();

    if (!opened) {
      logger.i('OnboardingBloc.requestPermissions did not open permissions');
      emit(const OnboardingState.notOnboarded());
      return;
    }

    logger.i('OnboardingBloc.requestPermissions completed');

    await _reload(trigger: 'requestPermissions');
  }

  Future<void> openHealthConnect() async {
    logger.d('OnboardingBloc.openHealthConnect started');

    final opened = await _healthConnectRepository.openProviderSettings();

    if (opened) {
      logger.i('OnboardingBloc.openHealthConnect completed');

      await _reload(trigger: 'openHealthConnect');
      return;
    }

    logger.i('OnboardingBloc.openHealthConnect did not open provider settings');
    emit(const OnboardingState.notOnboarded());
  }

  Future<void> _reload({required String trigger}) async {
    logger.d('OnboardingBloc.reload started: trigger=$trigger');

    emit(const OnboardingState.loading());

    try {
      final availability = await _healthConnectRepository.getAvailability();
      logger.i(
        'OnboardingBloc.reload completed: '
        'trigger=$trigger canSyncAnyData=${availability.canSyncAnyData}',
      );

      emit(_buildStateFromAvailability(availability));
    } catch (error, stackTrace) {
      logger.e(
        'OnboardingBloc.reload failed: trigger=$trigger',
        error: error,
        stackTrace: stackTrace,
      );
      emit(const OnboardingState.notOnboarded());
    }
  }

  OnboardingState _buildStateFromAvailability(
    HealthAvailability availability,
  ) => availability.canSyncAnyData
      ? const OnboardingState.onboarded()
      : const OnboardingState.notOnboarded();
}
