import 'package:debugger/ui/common/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({
    super.key,
    required this.appIcon,
    required this.appName,
    required this.appSubtitle,
  });

  final IconData appIcon;
  final String appName;
  final String appSubtitle;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: kcSurfaceColor,
      toolbarHeight: 70,
      elevation: 2,
      leadingWidth: 66,
      leading: Padding(
        padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: const Color.fromARGB(255, 2, 71, 61),
            border: Border.all(
                color: const Color.fromARGB(255, 5, 120, 148), width: 1.5),
          ),
          child: Icon(
            appIcon,
            size: 24,
            color: const Color.fromARGB(255, 9, 211, 238),
          ),
        ),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            appName,
            style: GoogleFonts.sourceCodePro(
                color: Colors.white,
                fontSize: 18,
                letterSpacing: -0.2,
                fontWeight: FontWeight.bold),
          ),
          Text(
            appSubtitle,
            style: GoogleFonts.lato(
                color: Colors.white70, fontSize: 12, letterSpacing: 0.5),
          )
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
