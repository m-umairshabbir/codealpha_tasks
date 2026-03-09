// classify_state.dart
import 'package:equatable/equatable.dart';

class ClassifyState extends Equatable {
  final bool isLoading;
  final String? category;
  final String? error;

  const ClassifyState({
    this.isLoading = false,
    this.category,
    this.error,
  });

  ClassifyState copyWith({
    bool? isLoading,
    String? category,
    String? error,
  }) {
    return ClassifyState(
      isLoading: isLoading ?? this.isLoading,
      category: category ?? this.category,
      error: error,
    );
  }

  @override
  List<Object?> get props => [isLoading, category, error];
}
