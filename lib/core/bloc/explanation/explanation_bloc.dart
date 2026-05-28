import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'explanation_event.dart';
import 'explanation_state.dart';

class ExplanationBloc extends Bloc<ExplanationEvent, ExplanationState> {
  ExplanationBloc() : super(const ExplanationState()) {
    on<ExplainContent>(_onExplainContent);
  }

  Future<void> _onExplainContent(ExplainContent event, Emitter<ExplanationState> emit) async {
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final response = await http.post(
        Uri.parse("http://159.65.217.138:5000/explain"),
        headers: {
          "Content-Type": "application/json",
          "User-Agent": "FlutterApp/1.0"
        },
        body: jsonEncode({"text": event.content}),
      );

      if (response.statusCode == 200) {
        final decodedBody = utf8.decode(response.bodyBytes);
        final json = jsonDecode(decodedBody);

        if (!json.containsKey('explanation')) {
          emit(state.copyWith(error: "Key 'explanation' not found in response", isLoading: false));
          return;
        }

        final explanation = json['explanation'] ?? 'No explanation provided';
        emit(state.copyWith(explanationText: explanation, isLoading: false));
      } else {
        emit(state.copyWith(error: "Failed: ${response.statusCode}", isLoading: false));
      }
    } catch (e) {
      emit(state.copyWith(error: "Error: $e", isLoading: false));
    }
  }
}
