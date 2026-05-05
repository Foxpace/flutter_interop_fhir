import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_interop_fhir/workspace/observations/bloc/observation_editor_state.dart';
import 'package:flutter_interop_fhir/workspace/workspace_models.dart';

class ObservationEditorCubit extends Cubit<ObservationEditorState> {
  ObservationEditorCubit(this._input)
    : primaryController = TextEditingController(
        text: _input.recordId == null ? '' : _input.primaryValue.toString(),
      ),
      secondaryController = TextEditingController(
        text: _input.recordId == null
            ? ''
            : _input.secondaryValue?.toString() ?? '',
      ),
      super(
        ObservationEditorState(
          selectedType: _input.type,
          effectiveAt: _input.effectiveAt,
          startAt: _input.startAt ?? _input.effectiveAt,
          endAt: _input.endAt ?? _input.effectiveAt,
        ),
      ) {
    primaryController.addListener(_clearErrorText);
    secondaryController.addListener(_clearErrorText);
  }

  final HealthObservationInput _input;
  final TextEditingController primaryController;
  final TextEditingController secondaryController;

  void selectType(HealthObservationRecordType type) {
    if (state.selectedType == type) {
      return;
    }

    primaryController.text = '';
    secondaryController.text = '';
    emit(state.copyWith(selectedType: type, errorText: null));
  }

  void setEffectiveAt(DateTime value) {
    emit(state.copyWith(effectiveAt: value, errorText: null));
  }

  void setStartAt(DateTime value) {
    emit(state.copyWith(startAt: value, errorText: null));
  }

  void setEndAt(DateTime value) {
    emit(state.copyWith(endAt: value, errorText: null));
  }

  void save(BuildContext context) {
    final primaryValue = double.tryParse(primaryController.text.trim());
    if (primaryValue == null) {
      emit(state.copyWith(errorText: 'Primary value must be numeric.'));
      return;
    }

    final secondaryText = secondaryController.text.trim();
    final secondaryValue = secondaryText.isEmpty
        ? null
        : double.tryParse(secondaryText);
    if (state.needsSecondaryValue && secondaryValue == null) {
      emit(state.copyWith(errorText: 'Secondary value must be numeric.'));
      return;
    }

    Navigator.of(context).pop(
      _input.copyWith(
        type: state.selectedType,
        primaryValue: primaryValue,
        secondaryValue: secondaryValue,
        effectiveAt: state.effectiveAt,
        startAt: state.needsTimeRange ? state.startAt : null,
        endAt: state.needsTimeRange ? state.endAt : null,
      ),
    );
  }

  void _clearErrorText() {
    if (state.errorText == null) {
      return;
    }

    emit(state.copyWith(errorText: null));
  }

  @override
  Future<void> close() {
    primaryController.dispose();
    secondaryController.dispose();
    return super.close();
  }
}
