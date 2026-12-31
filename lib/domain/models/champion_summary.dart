import 'package:equatable/equatable.dart';

/// Champion classes defined by Riot Games.
enum ChampionTag { assassin, fighter, mage, marksman, support, tank }

/// What the champion list needs to show one champion.
class ChampionSummary extends Equatable {
  const ChampionSummary({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.tags = const [],
  });

  final String id;
  final String name;
  final String imageUrl;
  final List<ChampionTag> tags;

  @override
  List<Object?> get props => [id, name, imageUrl, tags];
}
