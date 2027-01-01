import 'dart:math';

import 'package:flutter/material.dart';
import 'package:lol_app/app/utils/colors_app.dart';
import 'package:lol_app/domain/models/champion_detail.dart';

import 'ability_text_content.dart';
import 'detail_modal_ability_image_content.dart';
import 'icon_close_modal_content.dart';

class ModalAbilityContent extends StatelessWidget {
  const ModalAbilityContent({super.key, required this.spell});

  final Spell spell;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: min(360, MediaQuery.sizeOf(context).height * 0.6),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 35),
      decoration: const BoxDecoration(
        color: ColorsApp.primaryColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
      ),
      child: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Row(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AbilityImage(imageUrl: spell.imageUrl),
                    Expanded(
                      child: Padding(
                        // Room for the close button.
                        padding: const EdgeInsets.only(right: 48),
                        child: AbilityText(
                          title: '${spell.name}\nCooldown: \n',
                          text: '${spell.cooldown}',
                        ),
                      ),
                    ),
                  ],
                ),
                AbilityText(title: '\nDescription: ', text: spell.description),
                AbilityText(title: '\nTooltip: ', text: spell.tooltip),
              ],
            ),
            const IconCloseModalAbilities(),
          ],
        ),
      ),
    );
  }
}
