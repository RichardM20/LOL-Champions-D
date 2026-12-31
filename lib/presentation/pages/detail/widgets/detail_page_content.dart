import 'package:flutter/material.dart';
import 'package:lol_app/domain/models/champion_detail.dart';

import 'detail/detail_abilities_section_content.dart';
import 'detail/detail_about_section_content.dart';
import 'detail/detail_statistics_section_content.dart';
import 'detail/detail_top_content.dart';
import 'skins_section/detail_skin_section_content.dart';

class DetailPageContent extends StatelessWidget {
  const DetailPageContent({super.key, required this.champion});

  final ChampionDetail champion;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            DetailTopContent(champion: champion),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DetailAbilitiesContent(spells: champion.spells),
                  const Divider(height: 50),
                  StatisticsChampionContent(info: champion.info),
                  const Divider(height: 50),
                  DetailAboutContent(lore: champion.lore),
                  const Divider(height: 50),
                  DetailSkinSection(skins: champion.skins),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
