import 'package:flutter_test/flutter_test.dart';
import 'package:lol_app/domain/models/champion_summary.dart';
import 'package:lol_app/domain/models/lane.dart';

void main() {
  List<ChampionTag> acceptedBy(Lane lane) => [
    for (final tag in ChampionTag.values)
      if (lane.accepts(
        ChampionSummary(id: 'a', name: 'a', imageUrl: '', tags: [tag]),
      ))
        tag,
  ];

  test('each lane accepts its own classes', () {
    expect(acceptedBy(Lane.all), ChampionTag.values);
    expect(acceptedBy(Lane.top), [
      ChampionTag.assassin,
      ChampionTag.fighter,
      ChampionTag.tank,
    ]);
    expect(acceptedBy(Lane.mid), [
      ChampionTag.assassin,
      ChampionTag.fighter,
      ChampionTag.mage,
      ChampionTag.tank,
    ]);
    expect(acceptedBy(Lane.bot), [
      ChampionTag.marksman,
      ChampionTag.support,
      ChampionTag.tank,
    ]);
    expect(acceptedBy(Lane.jungle), [
      ChampionTag.assassin,
      ChampionTag.fighter,
    ]);
  });

  test('one excluded class is enough to leave a champion out', () {
    const champion = ChampionSummary(
      id: 'Ahri',
      name: 'Ahri',
      imageUrl: '',
      tags: [ChampionTag.mage, ChampionTag.assassin],
    );
    expect(Lane.jungle.accepts(champion), isFalse);
  });
}
