class QuizAnswerResult {
  final String questionId;
  final String question;
  final Map<String, String> options;
  final String correct;   // A/B/C/D
  final String selected;  // A/B/C/D

  QuizAnswerResult({
    required this.questionId,
    required this.question,
    required this.options,
    required this.correct,
    required this.selected,
  });

  bool get isCorrect => selected == correct;
}
