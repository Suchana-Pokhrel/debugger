// db model
import 'package:intl/intl.dart';

class CachedModel {
  final int id;
  final String query;
  final String responseJson;
  final int timeStamp;
  final bool isBookmarked;

  CachedModel(
      {required this.id,
      required this.query,
      required this.responseJson,
      required this.timeStamp,
      this.isBookmarked = false});

  //DB - MODEL
  factory CachedModel.fromMap(Map<String, dynamic> map) {
    return CachedModel(
        id: map["id"] ?? 0,
        query: map["query"] ?? 'Query Loading...',
        responseJson: map["response"] ?? 'No Response',
        timeStamp: map["timestamp"] ?? 0,
        isBookmarked: (map['isBookmarked'] ?? 0) == 1);
  }

  //MODEL - DB
  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "query": query,
      "response": responseJson,
      "timestamp": timeStamp,
      "isBookmarked": isBookmarked ? 1 : 0,
    };
  }

  String get formattedTime {
    final date = DateTime.fromMillisecondsSinceEpoch(timeStamp * 1000);
    return DateFormat('yyyy-MM-dd HH:mm').format(date);
  }
}
