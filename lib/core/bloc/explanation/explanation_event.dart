import 'package:equatable/equatable.dart';

abstract class ExplanationEvent extends Equatable {
  const ExplanationEvent();

  @override
  List<Object> get props => [];
}

class ExplainContent extends ExplanationEvent {
  final String content;

  const ExplainContent(this.content);

  @override
  List<Object> get props => [content];
}
