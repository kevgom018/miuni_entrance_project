abstract class GenerationState {}

class GenerationIdle extends GenerationState {}

class GenerationLoading extends GenerationState {}

class GenerationActive extends GenerationState {
  final String text;
  GenerationActive(this.text);
}

class GenerationFailed extends GenerationState {
  final Exception exception;
  GenerationFailed(this.exception);
}
