import 'package:equatable/equatable.dart';

abstract class SummaryEvent extends Equatable {
  const SummaryEvent();

  @override
  List<Object> get props => [];
}

class SummarizeContent extends SummaryEvent {
  final String content;

  const SummarizeContent(this.content);

  @override
  List<Object> get props => [content];
}
