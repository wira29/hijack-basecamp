import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hijact_basecamp/core/theme/color_pallete.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';

class NavItem extends StatelessWidget {
  NavItem({
    super.key,
    required this.selectedIndex,
    required this.index,
    required this.label,
    required this.icon,
    required this.changeScreen,
  });

  final int selectedIndex;
  int index;
  String label;
  String icon;
  Function changeScreen;

  @override
  Widget build(BuildContext context) {
    return Flexible(
      flex: selectedIndex == index ? 2 : 1,
      fit: FlexFit.tight,
      child: GestureDetector(
        onTap: () => changeScreen(index),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 0, vertical: 8),
          decoration: BoxDecoration(
            color: selectedIndex == index ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                icon,
                color:
                    selectedIndex == index
                        ? ColorPallete.primary
                        : Colors.white,
              ),
              if (selectedIndex == index) ...[
                8.width,
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: ColorPallete.secondary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
