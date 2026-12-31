import 'package:lol_app/domain/models/champion_detail.dart';
import 'package:lol_app/domain/models/champion_summary.dart';
import 'package:lol_app/domain/models/data_state.dart';

/// Source of champion data. Implementations report every problem as a
/// [DataFailed] and never throw.
abstract interface class ChampionRepository {
  Future<DataState<List<ChampionSummary>>> getChampions();

  Future<DataState<ChampionDetail>> getChampionDetail(String championId);
}
