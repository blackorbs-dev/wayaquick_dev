import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wayaquick/core/feedback/alert/alert_info.dart';

part 'ui_state.freezed.dart';

@freezed
sealed class UiState<T> with _$UiState<T> {
  const factory UiState.idle() = _Idle<T>;

  const factory UiState.loading() = _Loading<T>;

  const factory UiState.error(AlertInfo error) = _Error<T>;

  const factory UiState.success(T? data) = _Success<T>;
}