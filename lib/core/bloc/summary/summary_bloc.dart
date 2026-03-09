import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'summary_event.dart';
import 'summary_state.dart';

class SummaryBloc extends Bloc<SummaryEvent, SummaryState> {
  SummaryBloc() : super(const SummaryState()) {
    on<SummarizeContent>(_onSummarizeContent);
  }

  Future<void> _onSummarizeContent(SummarizeContent event, Emitter<SummaryState> emit) async {
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final response = await http.post(
        Uri.parse("http://137.184.226.99:5000/summarize"),
        headers: {
          "Content-Type": "application/json",
          "User-Agent": "FlutterApp/1.0" // 👈 add this to avoid some server-side truncation issues
        },
        body: jsonEncode({"text": event.content}),
      );

      // Log raw response bytes for debugging
      print("🟡 Raw bytes length: ${response.bodyBytes.length}");

      if (response.statusCode == 200) {
        final decodedBody = utf8.decode(response.bodyBytes);
        print("🟢 Decoded Body: $decodedBody");

        final json = jsonDecode(decodedBody);

        // Double check content
        if (!json.containsKey('summary')) {
          emit(state.copyWith(
              error: "Key 'summary' not found in response", isLoading: false));
          return;
        }

        final summary = json['summary'] ?? 'No summary provided';

        print("🔹 Summary Length: ${summary.length}");
        print("🔹 Summary Text: $summary");

        emit(state.copyWith(summaryText: summary, isLoading: false));
      } else {
        print("🔴 Error Response Body: ${response.body}");
        emit(state.copyWith(
            error: "Failed: ${response.statusCode}", isLoading: false));
      }
    } catch (e, stack) {
      print("🔥 Exception: $e");
      print("📛 Stack trace: $stack");
      emit(state.copyWith(error: "Error: $e", isLoading: false));
    }
  }
}
