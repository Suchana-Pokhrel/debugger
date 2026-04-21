import 'package:debugger/app/app.locator.dart';
import 'package:debugger/core/exceptions/api_exceptions.dart';
import 'package:debugger/core/exceptions/result.dart';
import 'package:debugger/core/services/api_service.dart';
import 'package:debugger/core/services/database_service.dart';
import 'package:debugger/models/answer_item_model.dart';
import 'package:debugger/models/cached_model.dart';
import 'package:debugger/models/debug_result_model.dart';
import 'package:debugger/models/stack_question_model.dart';

class DebugRepository {
  final ApiService _apiService = locator<ApiService>();
  final DatabaseService _databaseService = locator<DatabaseService>();

  Future<DebugResultModel> searchQuery(String query) async {
    try {
      final cachedJson = await _databaseService.getCache(query);
      if (cachedJson != null) {
        return DebugResultModel.fromJson(cachedJson, isFromCache: true);
      }
      final rawQuestions = await _apiService.searchAnswers(query);
      if (rawQuestions.isEmpty) {
        throw ApiExceptions(
            errorMessage:
                'No Results found for this error. Try simplying the question');
      }
      //extract answer
      final rawQuestion = rawQuestions.first;
      final questionModel = StackQuestionModel.fromJson(rawQuestion);
      //with question id
      final rawAnswer = await _apiService.fetchAnswer(questionModel.questionId);
      //mapping answer
      final answerModel =
          rawAnswer.map((e) => AnswerItemModel.fromJson((e))).toList();
      final result = _assembleResult(
          query: query, answers: answerModel, question: questionModel);
      await _databaseService.insertCache(query, result.toJson());
      return result;
    } catch (e) {
      throw ApiExceptions(errorMessage: 'Error finding the query: $e');
    }
  }

  Future<Result<List<CachedModel>>> getSearchHistory() async {
    try {
      final data = await _databaseService.getHistory();
      final searchHistory = data.map((e) => CachedModel.fromMap(e)).toList();
      return Ok(searchHistory);
    } catch (e) {
      return Error('Failed to load history: $e');
    }
  }

  Future<Result<void>> deleteCache() async {
    try {
      final deleteCache = await _databaseService.deleteCache();
      return Ok(deleteCache);
    } catch (e) {
      return Error('Failed to delete history: $e');
    }
  }

  Future<Result<void>> deleteItems() async {
    try {
      final deleteItem = await _databaseService.deleteItem();
      return Ok(deleteItem);
    } catch (e) {
      return Error('Failed to delete history: $e');
    }
  }

  DebugResultModel _assembleResult(
      {required String query,
      required StackQuestionModel question,
      required List<AnswerItemModel> answers}) {
    final sortedAnswer = answers;
    sortedAnswer.sort((a, b) => b.score.compareTo(a.score));
    final top3 = sortedAnswer.take(3).toList();
    return DebugResultModel(
        queryText: query,
        questionTitle: question.title,
        questionBody: question.body,
        tags: question.tags,
        questionScore: question.score,
        questionLink: question.link,
        answers: top3
            .map((e) => AnswerItemModel(
                answerId: e.answerId,
                body: e.body,
                score: e.score,
                isAccepted: e.isAccepted))
            .toList(),
        isFromCache: false);
  }
}
