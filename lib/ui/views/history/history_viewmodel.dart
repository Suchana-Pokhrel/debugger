import 'package:debugger/app/app.locator.dart';
import 'package:debugger/core/exceptions/result.dart';
import 'package:debugger/models/cached_model.dart';
import 'package:debugger/repository/debug_repository.dart';
import 'package:stacked/stacked.dart';

class HistoryViewModel extends BaseViewModel {
  DebugRepository debugRepository = locator<DebugRepository>();

  List<CachedModel> listOfErrors = [];

  String? errorMessage;

  Future<void> initialize() async {
    await loadHistory();
  }

  Future<void> loadHistory() async {
    setBusy(true);
    errorMessage = null;
    final result = await debugRepository.getSearchHistory();
    switch (result) {
      case Ok<List<CachedModel>>():
        listOfErrors = result.value;
      case Error<List<CachedModel>>():
        errorMessage = result.error;
    }
    setBusy(false);
  }

  Future<void> clearCache() async {
    final result = await debugRepository.deleteCache();
    switch (result) {
      case Ok<void>():
        listOfErrors = [];
      case Error<void>():
        errorMessage = result.error;
    }
    notifyListeners();
  }

  Future<void> deleteQueryItem() async {
    final result = await debugRepository.deleteItems();
    switch (result) {
      case Ok<void>():
        listOfErrors = [];
      case Error<void>():
        errorMessage = result.error;
    }
    notifyListeners();
  }
}
