import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:lol_app/app/utils/sound_player.dart';
import 'package:lol_app/data/datasources/remote/data_dragon_service.dart';
import 'package:lol_app/data/repositories/champion_repository_impl.dart';
import 'package:lol_app/domain/repositories/champion_repository.dart';
import 'package:lol_app/domain/usecases/get_champion_detail.dart';
import 'package:lol_app/domain/usecases/get_champions.dart';
import 'package:lol_app/presentation/blocs/detail/detail_cubit.dart';
import 'package:lol_app/presentation/blocs/home/home_cubit.dart';

abstract final class Injector {
  static void init(GetIt getIt) {
    getIt
      ..registerLazySingleton<SoundPlayer>(AssetSoundPlayer.new)
      ..registerLazySingleton(http.Client.new)
      ..registerLazySingleton(() => DataDragonService(getIt<http.Client>()))
      ..registerLazySingleton<ChampionRepository>(
        () => ChampionRepositoryImpl(getIt<DataDragonService>()),
      )
      ..registerLazySingleton(() => GetChampions(getIt<ChampionRepository>()))
      ..registerLazySingleton(
        () => GetChampionDetail(getIt<ChampionRepository>()),
      )
      ..registerFactory(() => HomeCubit(getIt<GetChampions>()))
      ..registerFactory(() => DetailCubit(getIt<GetChampionDetail>()));
  }
}
