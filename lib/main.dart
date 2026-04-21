import 'package:debugger/core/services/database_service.dart';
import 'package:flutter/material.dart';
import 'package:debugger/app/app.locator.dart';
import 'package:debugger/app/app.router.dart';
import 'package:stacked_services/stacked_services.dart';

Future<void> main() async {
  /// [WidgetsFlutterBinding.ensureInitialized] allows async operation to operate before run app.
  WidgetsFlutterBinding.ensureInitialized();

  /// [await] is used to make sure that the next line of code doesnot run until the current async task is completed.
  await setupLocator();
  await DatabaseService.instance.database;
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: Routes.startupView,
      debugShowCheckedModeBanner: false,
      onGenerateRoute: StackedRouter().onGenerateRoute,
      navigatorKey: StackedService.navigatorKey,
      navigatorObservers: [StackedService.routeObserver],
    );
  }
}
