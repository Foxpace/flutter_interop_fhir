import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_state.freezed.dart';

@freezed
sealed class OnboardingState with _$OnboardingState {
  const OnboardingState._();

  const factory OnboardingState.init() = OnboardingStateInit;

  const factory OnboardingState.loading() = OnboardingStateLoading;

  const factory OnboardingState.notOnboarded() = OnboardingStateNotOnboarded;

  const factory OnboardingState.onboarded() = OnboardingStateOnboarded;

  bool get isLoading => switch (this) {
    OnboardingStateLoading() => true,
    _ => false,
  };

  bool get isOnboarded => switch (this) {
    OnboardingStateOnboarded() => true,
    _ => false,
  };
}
