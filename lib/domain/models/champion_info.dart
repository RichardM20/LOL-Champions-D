import 'package:equatable/equatable.dart';

/// Ratings from 0 to 10 that Riot Games gives to each champion.
class ChampionInfo extends Equatable {
  const ChampionInfo({
    this.attack = 0,
    this.defense = 0,
    this.magic = 0,
    this.difficulty = 0,
  });

  final int attack;
  final int defense;
  final int magic;
  final int difficulty;

  @override
  List<Object?> get props => [attack, defense, magic, difficulty];
}
