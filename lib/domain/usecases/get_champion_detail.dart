import 'package:lol_app/domain/models/champion_detail.dart';
import 'package:lol_app/domain/models/data_state.dart';
import 'package:lol_app/domain/repositories/champion_repository.dart';

class GetChampionDetail {
  const GetChampionDetail(this._repository);

  final ChampionRepository _repository;

  Future<DataState<ChampionDetail>> call(String championId) async {
    if (championId.isEmpty) {
      return const DataFailed<ChampionDetail>(Failure.notFound);
    }
    return _repository.getChampionDetail(championId);
  }
}
