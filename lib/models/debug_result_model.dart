import 'package:debugger/models/answer_item_model.dart';

class DebugResultModel {
  final String queryText; //error user types
  final String questionTitle;
  final String questionBody;
  final List<String> tags;
  final int questionScore;
  final String questionLink;
  final List<AnswerItemModel> answers;
  final bool isFromCache;

  DebugResultModel(
      {required this.queryText,
      required this.questionTitle,
      required this.questionBody,
      required this.tags,
      required this.questionScore,
      required this.questionLink,
      required this.answers,
      required this.isFromCache});

  factory DebugResultModel.fromJson(Map<String, dynamic> json,
      {bool isFromCache = false}) {
    return DebugResultModel(
        queryText: json["queryText"] ?? "",
        questionTitle: json["questionTitle"] ?? "",
        questionBody: json["questionBody"] ?? '',
        tags: List<String>.from(json["tags"] ?? []),
        questionScore: json["questionScore"] ?? 0,
        questionLink: json["question_link"] ?? "",
        answers: (json['answer'] as List<dynamic>? ?? [])
            .map((e) => AnswerItemModel.fromJson(e))
            .toList(),
        isFromCache: isFromCache);
  }

  //saving to local storage
  Map<String, dynamic> toJson() {
    return {
      'queryText': queryText,
      'questionTitle': questionTitle,
      'questionBody': questionBody,
      'tags': tags,
      'questionScore': questionScore,
      'questionLink': questionLink,
      'answers': answers.map((e) => e.toJson()).toList(),
    };
  }
}
