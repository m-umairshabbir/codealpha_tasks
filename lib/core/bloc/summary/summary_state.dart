import 'package:equatable/equatable.dart';

class SummaryState extends Equatable {
  final bool isLoading;
  final String summaryText;
  final String? error;

  const SummaryState({
    this.isLoading = false,
    this.summaryText = '',
    this.error,
  });

  SummaryState copyWith({
    bool? isLoading,
    String? summaryText,
    String? error,
  }) {
    return SummaryState(
      isLoading: isLoading ?? this.isLoading,
      summaryText: summaryText ?? this.summaryText,
      error: error,
    );
  }

  @override
  List<Object?> get props => [isLoading, summaryText, error];
}
