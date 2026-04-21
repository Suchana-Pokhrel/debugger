import 'package:debugger/ui/views/home/home_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RecentHistory extends StatelessWidget {
  final HomeViewModel viewModel;
  const RecentHistory({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (context, index) {
        final items = viewModel.searchHistory[index];

        return ListTile(
          leading: const Icon(
            Icons.history_rounded,
            color: Colors.grey,
          ),
          title: Text(
            items.query,
            style: GoogleFonts.sourceCodePro(color: Colors.white, fontSize: 20),
          ),
          trailing: Text(
            "Searched on: ${items.formattedTime}",
            style: GoogleFonts.sourceCodePro(color: Colors.grey, fontSize: 12),
          ),
          // onTap: () {
          //   viewModel.searchController.text = items.query;
          //   viewModel.fetchAnswer(items.query);
          // },
        );
      },
    );
  }
}
