import 'package:flutter/material.dart';
import 'package:lol_app/domain/models/champion_detail.dart';
import 'package:lol_app/presentation/widgets/tap_target.dart';
import 'package:lol_app/presentation/widgets/tween_animation.dart';

import '../section_title.dart';
import 'modal/detail_modal_ability_content.dart';
import 'modal/detail_modal_ability_image_content.dart';

class DetailAbilitiesContent extends StatelessWidget {
  const DetailAbilitiesContent({super.key, required this.spells});

  final List<Spell> spells;

  void _showAbility(BuildContext context, Spell spell) {
    showBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
      ),
      builder: (context) => ModalAbilityContent(spell: spell),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle('Abilities'),
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, constraints) {
            // The four abilities fit in one row from 320 pixels of screen.
            final gaps = spells.length - 1;
            final free =
                constraints.maxWidth - spells.length * AbilityImage.size;
            final spacing = gaps > 0 ? (free / gaps).clamp(3.0, 24.0) : 0.0;
            return Wrap(
              spacing: spacing,
              runSpacing: 12,
              children: [
                for (final spell in spells)
                  TapTarget(
                    label: spell.name,
                    onTap: () => _showAbility(context, spell),
                    child: TweenAnimationWidget(
                      direction: AnimationDirection.top,
                      duration: const Duration(milliseconds: 350),
                      child: AbilityImage(imageUrl: spell.imageUrl),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
