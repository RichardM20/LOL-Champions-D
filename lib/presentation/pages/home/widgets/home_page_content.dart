import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lol_app/domain/models/lane.dart';
import 'package:lol_app/presentation/blocs/home/home_cubit.dart';
import 'package:lol_app/presentation/blocs/home/home_state.dart';

import 'home_search_content.dart';
import 'icon_appbar_content.dart';
import 'slider/slider_content.dart';
import 'tabbar_widget.dart';
import 'title_content.dart';

class HomePageContent extends StatelessWidget {
  const HomePageContent({super.key});

  @override
  Widget build(BuildContext context) {
    // Phones in landscape have no room for the full header.
    final compact = MediaQuery.sizeOf(context).height < 500;
    return DefaultTabController(
      length: Lane.values.length,
      child: Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        resizeToAvoidBottomInset: false,
        appBar: _HomeAppBar(compact: compact),
        body: _HomeBody(compact: compact),
      ),
    );
  }
}

class _HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _HomeAppBar({required this.compact});

  static const double _contentHeight = 210;
  static const double _compactContentHeight = 112;

  final bool compact;

  @override
  Size get preferredSize => Size.fromHeight(
    compact ? _compactContentHeight : max(_contentHeight, 200.h),
  );

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: const IconAppbarContent(),
      backgroundColor: Colors.transparent,
      bottom: PreferredSize(
        preferredSize: preferredSize,
        child: Column(
          children: [
            if (!compact) const TitleTabbarContent(),
            SearchChampionContent(height: compact ? 64 : 120),
            TabBarWidget(tabs: [for (final lane in Lane.values) lane.label]),
          ],
        ),
      ),
    );
  }
}

class _HomeBody extends StatelessWidget {
  const _HomeBody({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    // Height of the app bar plus the status bar.
    final headerHeight = MediaQuery.paddingOf(context).top + 8;
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: const AssetImage('assets/img/ashe-v.jpg'),
          fit: BoxFit.fill,
          colorFilter: ColorFilter.mode(
            Colors.black.withValues(alpha: 0.7),
            BlendMode.srcATop,
          ),
        ),
      ),
      padding: EdgeInsets.only(
        top: compact ? headerHeight : max(250, headerHeight),
      ),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder:
            (context, state) => TabBarView(
              physics: const BouncingScrollPhysics(),
              children: [
                for (final lane in Lane.values)
                  SliderContent(
                    // A new search starts again from the first champion.
                    key: ValueKey((lane, state.query)),
                    champions: state.championsIn(lane),
                  ),
              ],
            ),
      ),
    );
  }
}
