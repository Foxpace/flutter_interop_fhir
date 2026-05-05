import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_editor_state.freezed.dart';

@freezed
abstract class ProfileEditorState with _$ProfileEditorState {
  const factory ProfileEditorState({
    String? selectedGender,
    String? errorText,
  }) = _ProfileEditorState;
}
