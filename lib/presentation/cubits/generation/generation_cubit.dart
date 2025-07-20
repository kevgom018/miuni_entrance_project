import 'package:bloc/bloc.dart';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:miuni_entrance_project/presentation/cubits/generation/generation_state.dart';

class GenerationCubit extends Cubit<GenerationState> {
  late final GenerativeModel model;

  GenerationCubit() : super(GenerationIdle()) {
    model = FirebaseAI.googleAI().generativeModel(model: 'gemini-2.5-flash');
  }

  /// Generates content based on the provided [prompt].
  ///
  /// Emits a [GenerationLoading] state, then incrementally emits [GenerationActive]
  /// as the content is streamed. If an error occurs, emits [GenerationFailed].
  ///
  /// Throws an [Exception] if the generation process fails.
  ///
  /// Returns a [Future] that completes when the generation is finished.
  Future<void> generate(String prompt) async {
    try {
      final content = [Content.text(prompt)];
      emit(GenerationLoading());
      final Stream<GenerateContentResponse> response = model
          .generateContentStream(content);
      String result = '';
      await for (final part in response) {
        result += part.text ?? '';
        emit(GenerationActive(result));
      }
    } on Exception catch (e) {
      emit(GenerationFailed(e));
    }
    emit(GenerationIdle());
  }

  /// Generates a prompt based on the given [serviceName] to create a concise and appealing
  /// service description using the Gemini model.
  ///
  /// This method builds a structured prompt and passes it to [generate], which handles
  /// streaming and emitting the resulting content.
  void generateDescription(String serviceName) {
    final prompt =
        "Write a concise and engaging description for a user-created service titled ‘$serviceName’. Highlight what the service offers, the key benefits to customers, and make it sound appealing and trustworthy. Keep it under 3 sentences and easy to understand.";
    generate(prompt);
  }


  /// Updates a previously generated service description to make it clearer,
  /// more engaging, or better aligned with marketing goals.
  ///
  /// This method sends the [previousDescription] to the Gemini model with a
  /// prompt asking for improvements while keeping the original intent intact.
  /// The [generate] method handles streaming and emitting the result.
  void updateDescription(String previousDescription) {
    final prompt =
        "Revise the following service description to make it clearer, more engaging, and more persuasive, while preserving its original meaning. Return only one improved version, without any alternatives, options, or explanations. Keep it concise, under 3 sentences, and easy to understand:\n\n"
        "$previousDescription";
    generate(prompt);
  }
}
