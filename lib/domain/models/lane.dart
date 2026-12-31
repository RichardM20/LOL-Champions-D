import 'package:lol_app/domain/models/champion_summary.dart';

/// Lanes a champion can be filtered by.
///
/// Data Dragon does not say which lane a champion plays, so each lane rules
/// out the classes that are uncommon in it. To add a lane, add a value here.
enum Lane {
  all('All', {}),
  top('Top Lane', {
    ChampionTag.mage,
    ChampionTag.support,
    ChampionTag.marksman,
  }),
  mid('Mid Lane', {ChampionTag.marksman, ChampionTag.support}),
  bot('Bot Lane', {
    ChampionTag.assassin,
    ChampionTag.fighter,
    ChampionTag.mage,
  }),
  jungle('Jungle', {
    ChampionTag.mage,
    ChampionTag.marksman,
    ChampionTag.support,
    ChampionTag.tank,
  });

  const Lane(this.label, this.excludedTags);

  final String label;
  final Set<ChampionTag> excludedTags;

  bool accepts(ChampionSummary champion) =>
      !champion.tags.any(excludedTags.contains);
}
