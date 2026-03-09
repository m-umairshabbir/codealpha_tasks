// classify_event.dart
import 'package:equatable/equatable.dart';

abstract class ClassifyEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ClassifyTextRequested extends ClassifyEvent {
  final String text;

  ClassifyTextRequested(this.text);

  @override
  List<Object?> get props => [text];
}
