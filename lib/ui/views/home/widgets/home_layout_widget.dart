import 'package:debugger/core/shared/app_bar_widget.dart';
import 'package:debugger/ui/common/app_colors.dart';
import 'package:debugger/ui/common/ui_helpers.dart';
import 'package:flutter/material.dart';

class HomeLayoutWidget extends StatelessWidget {
  final IconData appIcon;
  final String appName;
  final String appSubtitle;
  final Widget textField;
  final IconData recentIcon;
  final String recentText;
  final Widget listView;

  const HomeLayoutWidget({
    super.key,
    required this.appIcon,
    required this.appName,
    required this.appSubtitle,
    required this.textField,
    required this.recentIcon,
    required this.recentText,
    required this.listView,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kcBackgroundColor,
      appBar: AppBarWidget(
          appIcon: appIcon, appName: appName, appSubtitle: appSubtitle),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(10, 20, 10, 0),
        child: Column(
          children: [
            textField,
            verticalSpaceMedium,
            Row(
              children: [
                Icon(
                  recentIcon,
                  color: kcTextMediumColor,
                  size: 20,
                ),
                horizontalSpaceTiny,
                Text(
                  recentText,
                  style:
                      const TextStyle(color: kcTextMediumColor, fontSize: 16),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
