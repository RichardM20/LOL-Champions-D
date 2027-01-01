import 'package:flutter/material.dart';
import 'package:lol_app/app/utils/layout.dart';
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
    final layout = DetailLayout(MediaQuery.sizeOf(context));
    final abilities = DetailAbilitiesContent(spells: champion.spells);
    final statistics = StatisticsChampionContent(info: champion.info);
    final about = DetailAboutContent(lore: champion.lore);
    const divider = Divider(height: 50);
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            DetailTopContent(champion: champion, layout: layout),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: layout.sidePadding,
                vertical: 10,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (layout.hasTwoColumns)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 64,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [abilities, divider, statistics],
                          ),
                        ),
                        Expanded(child: about),
                      ],
                    )
                  else ...[
                    abilities,
                    divider,
                    statistics,
                    divider,
                    about,
                  ],
                  divider,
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
