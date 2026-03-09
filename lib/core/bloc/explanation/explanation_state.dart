import 'package:equatable/equatable.dart';

class ExplanationState extends Equatable {
  final bool isLoading;
  final String explanationText;
  final String? error;

  const ExplanationState({
    this.isLoading = false,
    this.explanationText = '',
    this.error,
  });

  ExplanationState copyWith({
    bool? isLoading,
    String? explanationText,
    String? error,
  }) {
    return ExplanationState(
      isLoading: isLoading ?? this.isLoading,
      explanationText: explanationText ?? this.explanationText,
      error: error,
    );
  }

  @override
  List<Object?> get props => [isLoading, explanationText, error];
}
