import 'package:debugger/repository/debug_repository.dart';
import 'package:debugger/ui/views/home/home_view.dart';
import 'package:debugger/ui/views/startup/startup_view.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:debugger/core/services/api_service.dart';
import 'package:debugger/core/services/database_service.dart';
import 'package:debugger/ui/views/result/result_view.dart';
import 'package:debugger/ui/views/history/history_view.dart';
import 'package:debugger/ui/views/main/main_view.dart';
// @stacked-import

@StackedApp(
  routes: [
    MaterialRoute(page: HomeView),
    MaterialRoute(page: StartupView),
    MaterialRoute(page: ResultView),
    MaterialRoute(page: HistoryView),
    MaterialRoute(page: MainView, initial: true),
// @stacked-route
  ],
  dependencies: [
    LazySingleton(classType: NavigationService),
    LazySingleton(classType: ApiService),
    LazySingleton(classType: DatabaseService),
    LazySingleton(classType: DebugRepository),
// @stacked-service
  ],
)
class App {}
