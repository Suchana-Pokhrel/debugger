class AnswerItemModel {
  final int answerId;
  final String body;
  final int score;
  final bool isAccepted;

  AnswerItemModel(
      {required this.answerId,
      required this.body,
      required this.score,
      required this.isAccepted});

  factory AnswerItemModel.fromJson(Map<String, dynamic> json) {
    return AnswerItemModel(
        answerId: json["answerId"] ?? 0,
        body: json["body"] ?? "",
        score: json["score"] ?? 0,
        isAccepted: json["isAccepted"] ?? false);
  }

  Map<String, dynamic> toJson() {
    return {
      'answerId': answerId,
      'body': body,
      'score': score,
      "isAccepted": isAccepted,
    };
  }
}
