import 'package:equatable/equatable.dart';
import 'package:lol_app/domain/models/champion_info.dart';

/// Full information of one champion.
class ChampionDetail extends Equatable {
  const ChampionDetail({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.lore = '',
    this.tags = const [],
    this.info = const ChampionInfo(),
    this.spells = const [],
    this.skins = const [],
  });

  final String id;
  final String name;
  final String imageUrl;
  final String lore;
  final List<String> tags;
  final ChampionInfo info;
  final List<Spell> spells;
  final List<Skin> skins;

  @override
  List<Object?> get props => [
    id,
    name,
    imageUrl,
    lore,
    tags,
    info,
    spells,
    skins,
  ];
}

class Spell extends Equatable {
  const Spell({
    required this.name,
    required this.imageUrl,
    this.description = '',
    this.tooltip = '',
    this.cooldown = const [],
  });

  final String name;
  final String imageUrl;
  final String description;
  final String tooltip;

  /// Seconds of cooldown at each level of the ability.
  final List<num> cooldown;

  @override
  List<Object?> get props => [name, imageUrl, description, tooltip, cooldown];
}

class Skin extends Equatable {
  const Skin({required this.name, required this.imageUrl});

  final String name;
  final String imageUrl;

  @override
  List<Object?> get props => [name, imageUrl];
}
