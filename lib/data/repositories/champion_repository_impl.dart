import 'dart:developer';

import 'package:lol_app/data/datasources/remote/data_dragon_service.dart';
import 'package:lol_app/data/mappers/champion_mapper.dart';
import 'package:lol_app/domain/models/champion_detail.dart';
import 'package:lol_app/domain/models/champion_summary.dart';
import 'package:lol_app/domain/models/data_state.dart';
import 'package:lol_app/domain/repositories/champion_repository.dart';

class ChampionRepositoryImpl implements ChampionRepository {
  const ChampionRepositoryImpl(this._service);

  final DataDragonService _service;

  @override
  Future<DataState<List<ChampionSummary>>> getChampions() => _guard(() async {
    final version = await _service.getVersion();
    return ChampionMapper.summariesFromJson(
      await _service.getChampions(version),
    );
  });

  @override
  Future<DataState<ChampionDetail>> getChampionDetail(String championId) =>
      _guard(() async {
        final version = await _service.getVersion();
        return ChampionMapper.detailFromJson(
          await _service.getChampionDetail(version, championId),
          version: version,
        );
      });

  Future<DataState<T>> _guard<T>(Future<T> Function() request) async {
    try {
      return DataSuccess(await request());
    } on HttpStatusException catch (e) {
      // Data Dragon answers 403 for files that do not exist.
      return DataFailed<T>(
        e.statusCode == 404 || e.statusCode == 403
            ? Failure.notFound
            : Failure.server,
      );
    } on ConnectionException {
      return DataFailed<T>(Failure.connection);
    } catch (e, stackTrace) {
      log('Unexpected champion data', error: e, stackTrace: stackTrace);
      return DataFailed<T>(Failure.invalidData);
    }
  }
}
