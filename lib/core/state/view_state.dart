import 'package:equatable/equatable.dart';

/// Status of a screen's primary data load.
enum ViewStatus { initial, loading, success, failure }

/// Generic view-model state shared by the feature cubits.
///
/// Keeps every screen's loading / empty / error handling identical, which is
/// what lets the UI layer render skeletons and error states consistently.
class ViewState<T> extends Equatable {
  const ViewState({
    this.status = ViewStatus.initial,
    this.data,
    this.errorMessage,
  });

  final ViewStatus status;
  final T? data;
  final String? errorMessage;

  bool get isLoading =>
      status == ViewStatus.initial || status == ViewStatus.loading;
  bool get isFailure => status == ViewStatus.failure;
  bool get isSuccess => status == ViewStatus.success;

  ViewState<T> copyWith({
    ViewStatus? status,
    T? data,
    String? errorMessage,
  }) {
    return ViewState<T>(
      status: status ?? this.status,
      data: data ?? this.data,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, data, errorMessage];
}
