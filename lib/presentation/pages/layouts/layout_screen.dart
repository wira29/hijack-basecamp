import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijact_basecamp/core/theme/color_pallete.dart';
import 'package:hijact_basecamp/core/utils/extensions/extensions.dart';
import 'package:hijact_basecamp/presentation/pages/home/map_screen.dart';
import 'package:hijact_basecamp/presentation/pages/layouts/widgets/nav_item.dart';
import 'package:hijact_basecamp/presentation/pages/settings/setting_screen.dart';
import 'package:hijact_basecamp/presentation/pages/users/user_screen.dart';

class LayoutScreen extends ConsumerStatefulWidget {
  static const String routeName = '/layout';
  const LayoutScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends ConsumerState<LayoutScreen> {
  int selectedIndex = 0;

  List<Widget> screens = [
    MapScreen(data: {"from": "basemap"}),
    UserScreen(),
    SettingScreen(),
  ];

  void changeScreen(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24, top: 8),
        child: Container(
          width: context.width,
          height: 60,
          decoration: BoxDecoration(
            color: ColorPallete.primary,
            borderRadius: BorderRadius.circular(48),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                NavItem(
                  selectedIndex: selectedIndex,
                  index: 0,
                  label: "Beranda",
                  icon: "assets/icons/home-icon.svg",
                  changeScreen: changeScreen,
                ),
                NavItem(
                  selectedIndex: selectedIndex,
                  index: 1,
                  label: "Pendaki",
                  icon: "assets/icons/setting-icon.svg",
                  changeScreen: changeScreen,
                ),
                NavItem(
                  selectedIndex: selectedIndex,
                  index: 2,
                  label: "Pengaturan",
                  icon: "assets/icons/setting-icon.svg",
                  changeScreen: changeScreen,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
