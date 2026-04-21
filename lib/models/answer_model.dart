//api model
class AnswerModel {
  final int answerId;
  final int questionId;
  final String body;
  final int score;
  final bool isAccepted;
  final int creationDate;

  AnswerModel(
      {required this.answerId,
      required this.questionId,
      required this.body,
      required this.score,
      required this.isAccepted,
      required this.creationDate});

  factory AnswerModel.fromJson(Map<String, dynamic> json) {
    return AnswerModel(
        answerId: json["answer_id"] ?? 0,
        questionId: json["question_id"] ?? 0,
        body: json["body"] ?? "No Body",
        score: json["score"] ?? 0,
        isAccepted: json["is_accepted"] ?? false,
        creationDate: json["created_date"] ?? 0);
  }
}
