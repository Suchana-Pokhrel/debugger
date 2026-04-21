import 'package:debugger/ui/views/history/history_view.dart';
import 'package:debugger/ui/views/home/home_view.dart';
import 'package:debugger/ui/views/result/result_view.dart';
import 'package:flutter/widgets.dart';
import 'package:stacked/stacked.dart';

class MainViewModel extends IndexTrackingViewModel {
  List<Widget> get views => const [HomeView(), HistoryView(), ResultView()];
}
