import 'package:freezed_annotation/freezed_annotation.dart';

part 'error_info.freezed.dart';
part 'error_info.g.dart';

StackTrace? _stackTraceFromJson(String? value) =>
    value == null ? null : StackTrace.fromString(value);

String? _stackTraceToJson(StackTrace? value) => value?.toString();

@freezed
abstract class ErrorInfo with _$ErrorInfo {
  const ErrorInfo._();

  const factory ErrorInfo({
    required String message,
    @JsonKey(fromJson: _stackTraceFromJson, toJson: _stackTraceToJson)
    StackTrace? stackTrace,
    @JsonKey(includeFromJson: false, includeToJson: false) Object? object,
  }) = _ErrorInfo;

  factory ErrorInfo.fromJson(Map<String, dynamic> json) =>
      _$ErrorInfoFromJson(json);

  factory ErrorInfo.from(
    Object error, {
    String? message,
    StackTrace? stackTrace,
  }) => ErrorInfo(
    message: message ?? error.toString(),
    stackTrace: stackTrace,
    object: error,
  );
}
