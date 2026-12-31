import 'package:lol_app/domain/models/champion_summary.dart';
import 'package:lol_app/domain/models/data_state.dart';
import 'package:lol_app/domain/repositories/champion_repository.dart';

class GetChampions {
  const GetChampions(this._repository);

  final ChampionRepository _repository;

  Future<DataState<List<ChampionSummary>>> call() => _repository.getChampions();
}
