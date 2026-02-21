class QuizQuestionModel {
  final String id;
  final String categoryId;
  final String categoryName;
  final String question;
  final Map<String, String> options; // A,B,C,D
  final String correct; // A/B/C/D

  QuizQuestionModel({
    required this.id,
    required this.categoryId,
    required this.categoryName,
    required this.question,
    required this.options,
    required this.correct,
  });

  factory QuizQuestionModel.fromJson(Map<String, dynamic> json) {
    final opts = (json["options"] as Map?) ?? {};
    return QuizQuestionModel(
      id: (json["id"] ?? "").toString(),
      categoryId: (json["category_id"] ?? "").toString(),
      categoryName: (json["category_name"] ?? "").toString(),
      question: (json["question"] ?? "").toString(),
      options: {
        "A": (opts["A"] ?? "").toString(),
        "B": (opts["B"] ?? "").toString(),
        "C": (opts["C"] ?? "").toString(),
        "D": (opts["D"] ?? "").toString(),
      },
      correct: (json["correct"] ?? "").toString().toUpperCase(),
    );
  }
}
