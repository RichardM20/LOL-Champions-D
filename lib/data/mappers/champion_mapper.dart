import 'package:lol_app/app/config/data_dragon_config.dart';
import 'package:lol_app/domain/models/champion_detail.dart';
import 'package:lol_app/domain/models/champion_info.dart';
import 'package:lol_app/domain/models/champion_summary.dart';

typedef Json = Map<String, dynamic>;

/// Turns Data Dragon JSON into domain models.
///
/// Only `id` is required. Other missing fields get an empty value and unknown
/// tags are skipped, so new data from Riot Games does not break the app.
abstract final class ChampionMapper {
  static List<ChampionSummary> summariesFromJson(Json json) => [
    for (final champion in (json['data'] as Json).values)
      _summary(champion as Json),
  ];

  static ChampionDetail detailFromJson(Json json, {required String version}) {
    final champion = (json['data'] as Json).values.first as Json;
    final id = champion['id'] as String;
    return ChampionDetail(
      id: id,
      name: champion['name'] as String? ?? id,
      imageUrl: DataDragonConfig.splashImage(id),
      lore: champion['lore'] as String? ?? '',
      tags: _list(champion['tags']).cast<String>().toList(),
      info: _info(champion['info'] as Json?),
      spells: [
        for (final spell in _list(champion['spells']))
          _spell(spell as Json, version),
      ],
      skins: [
        // Color variants come with a parent skin and have no image of their own.
        for (final skin in _list(champion['skins']).cast<Json>())
          if (skin['parentSkin'] == null) _skin(skin, id),
      ],
    );
  }

  static ChampionSummary _summary(Json json) {
    final id = json['id'] as String;
    return ChampionSummary(
      id: id,
      name: json['name'] as String? ?? id,
      imageUrl: DataDragonConfig.splashImage(id),
      tags: [
        for (final tag in _list(json['tags']))
          if (ChampionTag.values.asNameMap()[(tag as String).toLowerCase()]
              case final known?)
            known,
      ],
    );
  }

  static ChampionInfo _info(Json? json) => ChampionInfo(
    attack: _int(json?['attack']),
    defense: _int(json?['defense']),
    magic: _int(json?['magic']),
    difficulty: _int(json?['difficulty']),
  );

  static Spell _spell(Json json, String version) => Spell(
    name: json['name'] as String? ?? '',
    imageUrl: DataDragonConfig.spellImage(
      version,
      (json['image'] as Json?)?['full'] as String? ?? '${json['id']}.png',
    ),
    description: _plainText(json['description'] as String?),
    tooltip: _plainText(json['tooltip'] as String?),
    cooldown: _list(json['cooldown']).cast<num>().toList(),
  );

  static Skin _skin(Json json, String championId) => Skin(
    name: json['name'] as String? ?? '',
    imageUrl: DataDragonConfig.splashImage(championId, skin: _int(json['num'])),
  );

  static List<Object?> _list(Object? value) => value as List? ?? const [];

  static int _int(Object? value) => (value as num?)?.toInt() ?? 0;

  /// Data Dragon marks up its texts with tags such as `<br />` and
  /// `<physicalDamage>`, which the app would show as they are.
  static String _plainText(String? text) =>
      (text ?? '')
          .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
          .replaceAll(RegExp(r'</?[a-zA-Z][^>]*>'), '')
          .trim();
}
