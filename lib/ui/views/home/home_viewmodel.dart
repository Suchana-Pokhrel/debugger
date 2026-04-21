import 'package:debugger/app/app.locator.dart';
import 'package:debugger/core/exceptions/api_exceptions.dart';
import 'package:debugger/core/exceptions/result.dart';
import 'package:debugger/models/cached_model.dart';
import 'package:debugger/models/debug_result_model.dart';
import 'package:debugger/repository/debug_repository.dart';
import 'package:debugger/ui/views/home/home_view.form.dart';
import 'package:stacked/stacked.dart';

class HomeViewModel extends FormViewModel with $HomeView {
  final debugRepository = locator<DebugRepository>();

  DebugResultModel? searchResult;

  List<CachedModel> searchHistory = [];

  String? errorMessage;

  Future<void> initialize() async {
    await loadHistory();
  }

  Future<void> fetchAnswer(String query) async {
    searchResult = null;
    errorMessage = null;
    setBusy(true);
    try {
      searchResult = await debugRepository.searchQuery(query);
    } on ApiExceptions catch (e) {
      errorMessage = e.errorMessage;
    } catch (e) {
      errorMessage = 'Something went wrong';
    } finally {
      setBusy(false);
    }
  }

  Future<void> loadHistory() async {
    setBusy(true);

    final result = await debugRepository.getSearchHistory();
    switch (result) {
      case Ok<List<CachedModel>>():
        searchHistory = result.value;
      case Error<List<CachedModel>>():
        errorMessage = result.error;
    }

    setBusy(false);
    notifyListeners();
  }

  Future<void> onClear() async {
    searchController.clear();
  }

  Future<void> onRefresh() async {
    if (searchValue != null && searchValue!.isNotEmpty) {
      await fetchAnswer(searchValue!);
    }
  }
}
