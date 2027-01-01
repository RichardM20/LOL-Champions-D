import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:lol_app/app/config/router.dart';
import 'package:lol_app/app/utils/layout.dart';
import 'package:lol_app/app/utils/sound_player.dart';
import 'package:lol_app/domain/models/champion_summary.dart';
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
    final layout = HomeLayout.of(MediaQuery.sizeOf(context));
    return DefaultTabController(
      length: Lane.values.length,
      child: Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        resizeToAvoidBottomInset: false,
        appBar: _HomeAppBar(layout: layout),
        body: _HomeBody(layout: layout),
      ),
    );
  }
}

class _HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _HomeAppBar({required this.layout});

  final HomeLayout layout;

  @override
  Size get preferredSize => Size.fromHeight(layout.headerHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: const IconAppbarContent(),
      leadingWidth:
          MediaQuery.sizeOf(context).width >= HomeLayout.centeredTabsFrom
              ? 80
              : null,
      backgroundColor: Colors.transparent,
      bottom: PreferredSize(
        preferredSize: preferredSize,
        child: Column(
          children: [
            if (layout.hasTitle) const TitleTabbarContent(),
            SearchChampionContent(height: layout.searchHeight),
            TabBarWidget(
              tabs: [for (final lane in Lane.values) lane.label],
              centered:
                  MediaQuery.sizeOf(context).width >=
                  HomeLayout.centeredTabsFrom,
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeBody extends StatelessWidget {
  const _HomeBody({required this.layout});

  final HomeLayout layout;

  void _open(BuildContext context, ChampionSummary champion) {
    unawaited(GetIt.instance<SoundPlayer>().playButtonSound());
    context.go(AppRoutes.detailOf(champion.id));
  }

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
          fit: BoxFit.cover,
          alignment: const Alignment(0, -0.7),
          colorFilter: ColorFilter.mode(
            Colors.black.withValues(alpha: 0.7),
            BlendMode.srcATop,
          ),
        ),
      ),
      padding: EdgeInsets.only(top: max(layout.minContentTop, headerHeight)),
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
                    onOpen: (champion) => _open(context, champion),
                  ),
              ],
            ),
      ),
    );
  }
}
