import 'package:debugger/ui/common/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'main_viewmodel.dart';

class MainView extends StackedView<MainViewModel> {
  const MainView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    MainViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      body: IndexedStack(
        index: viewModel.currentIndex,
        children: viewModel.views,
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
              icon: const Icon(Icons.home_outlined),
              activeIcon: Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: kcPrimaryColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.home,
                  color: kcPrimaryColor,
                ),
              ),
              label: 'Home'),
          BottomNavigationBarItem(
              icon: const Icon(Icons.history),
              activeIcon: Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: kcPrimaryColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.history_outlined,
                  color: kcPrimaryColor,
                ),
              ),
              label: 'History'),
          BottomNavigationBarItem(
              icon: const Icon(Icons.bookmark),
              activeIcon: Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: kcPrimaryColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.bookmark_add,
                  color: kcPrimaryColor,
                ),
              ),
              label: 'Saved'),
        ],
        currentIndex: viewModel.currentIndex,
        backgroundColor: kcSurfaceColor,
        elevation: 3,
        onTap: viewModel.setIndex,
        selectedItemColor: kcPrimaryColor,
        unselectedItemColor: const Color.fromARGB(255, 222, 219, 219),
      ),
    );
  }

  @override
  MainViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      MainViewModel();
}
