import 'package:debugger/ui/common/app_colors.dart';
import 'package:debugger/ui/views/home/home_view.form.dart';
import 'package:debugger/ui/views/home/widgets/home_layout_widget.dart';
import 'package:debugger/ui/views/home/widgets/recent_history.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked/stacked_annotations.dart';
import 'home_viewmodel.dart';

@FormView(fields: [FormTextField(name: 'search')])
class HomeView extends StackedView<HomeViewModel> with $HomeView {
  const HomeView({Key? key}) : super(key: key);
  @override
  Widget builder(BuildContext context, HomeViewModel viewModel, Widget? child) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => viewModel.onRefresh(),
          child: viewModel.isBusy
              ? const Center(
                  child: CircularProgressIndicator(
                    color: Colors.black,
                  ),
                )
              : HomeLayoutWidget(
                  appIcon: Icons.code_rounded,
                  appName: 'Debug Assistant',
                  appSubtitle: 'Find solutions instantly',
                  textField: TextField(
                    controller: viewModel.searchController,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (value) {
                      final query = value.trim();
                      if (query.isNotEmpty) {
                        viewModel.fetchAnswer(query);
                      }
                    },
                    decoration: InputDecoration(
                        enabledBorder: const OutlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromARGB(255, 95, 94, 94),
                                width: 1),
                            borderRadius:
                                BorderRadius.all(Radius.circular(20))),
                        focusedBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: Colors.white, width: 0),
                            borderRadius: BorderRadius.circular(10)),
                        hintText: 'Paste your error here...',
                        hintStyle: const TextStyle(
                            color: kcTextMediumColor, fontSize: 14),
                        prefixIcon: const Icon(
                          Icons.search,
                          size: 25,
                          color: Colors.grey,
                        ),
                        suffixIcon: ValueListenableBuilder<TextEditingValue>(
                          valueListenable: viewModel.searchController,
                          builder: (context, value, child) {
                            return value.text.isNotEmpty
                                ? IconButton(
                                    onPressed: () {
                                      viewModel.onClear();
                                    },
                                    icon: const Icon(Icons.clear_all))
                                : const SizedBox();
                          },
                        )),
                    style: const TextStyle(color: Colors.white),
                  ),
                  recentIcon: Icons.watch_later_outlined,
                  recentText: 'Recent Searches',
                  listView:
                      Expanded(child: RecentHistory(viewModel: viewModel)),
                ),
        ),
      ),
    );
  }

  @override
  void onViewModelReady(HomeViewModel viewModel) {
    syncFormWithViewModel(viewModel);
    viewModel.initialize();
  }

  @override
  void onDispose(HomeViewModel viewModel) {
    disposeForm();
    super.onDispose(viewModel);
  }

  @override
  HomeViewModel viewModelBuilder(BuildContext context) => HomeViewModel();
}
