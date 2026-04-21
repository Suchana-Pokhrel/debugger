//api model
class StackQuestionModel {
  final int questionId;
  final String title;
  final String body;
  final List<String> tags;
  final int score;
  final int answerCount;
  final bool isAnswered;
  final int? acceptedAnswer;
  final int viewCount;
  final String link;
  final int creationDate;

  StackQuestionModel(
      {required this.questionId,
      required this.title,
      required this.body,
      required this.tags,
      required this.score,
      required this.answerCount,
      required this.isAnswered,
      required this.acceptedAnswer,
      required this.viewCount,
      required this.link,
      required this.creationDate});

  factory StackQuestionModel.fromJson(Map<String, dynamic> json) {
    return StackQuestionModel(
        questionId: json["question_id"] ?? 0,
        title: json["title"] ?? "Empty Title",
        body: json["body"] ?? "Empty body",
        tags: List<String>.from(json["tags"] ?? []),
        score: json["score"] ?? 0,
        answerCount: json["answer_count"] ?? 0,
        isAnswered: json["is_answered"] ?? false,
        acceptedAnswer: json["accepted_answer_id"] ?? 0,
        viewCount: json["view_count"] ?? 0,
        link: json["link"] ?? "",
        creationDate: json["created_date"] ?? 0);
  }
}
