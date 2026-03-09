// classify_bloc.dart
import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'classify_event.dart';
import 'classify_state.dart';

class ClassifyBloc extends Bloc<ClassifyEvent, ClassifyState> {
  ClassifyBloc() : super(const ClassifyState()) {
    on<ClassifyTextRequested>(_onClassifyTextRequested);
  }

  Future<void> _onClassifyTextRequested(
      ClassifyTextRequested event, Emitter<ClassifyState> emit) async {
    emit(state.copyWith(isLoading: true,category: '', error: null));

    try {
      final response = await http.post(
        Uri.parse('http://137.184.226.99:5000/classify'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"text": event.text}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        emit(state.copyWith(
          category: data['category'] ?? 'Unknown',
          isLoading: false,
        ));
      } else {
        emit(state.copyWith(
          error: "Error: ${response.statusCode}",
          isLoading: false,
        ));
      }
    } catch (e) {
      emit(state.copyWith(error: e.toString(), isLoading: false));
    }
  }
}
