import 'package:flutter/material.dart';
import 'package:lol_app/app/utils/colors_app.dart';
import 'package:lol_app/app/utils/font_app.dart';

class TabBarWidget extends StatelessWidget {
  const TabBarWidget({super.key, required this.tabs});
  final List<String> tabs;
  @override
  Widget build(BuildContext context) {
    return TabBar(
      isScrollable: true,
      physics: const BouncingScrollPhysics(),
      indicatorColor: Colors.amber,
      labelColor: ColorsApp.secondaryColor,
      indicatorSize: TabBarIndicatorSize.label,
      unselectedLabelColor: Colors.white,
      unselectedLabelStyle: const TextStyle(
        fontSize: 15,
        fontFamily: FontFamilyApp.medium,
      ),
      labelStyle: const TextStyle(
        fontSize: 15,
        fontFamily: FontFamilyApp.medium,
      ),
      tabs: List.generate(tabs.length, (index) => Tab(text: tabs[index])),
    );
  }
}
