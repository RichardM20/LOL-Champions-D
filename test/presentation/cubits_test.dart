import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lol_app/app/utils/difficulty.dart';
import 'package:lol_app/domain/models/champion_detail.dart';
import 'package:lol_app/domain/models/champion_summary.dart';
import 'package:lol_app/domain/models/data_state.dart';
import 'package:lol_app/domain/models/lane.dart';
import 'package:lol_app/domain/usecases/get_champion_detail.dart';
import 'package:lol_app/domain/usecases/get_champions.dart';
import 'package:lol_app/presentation/blocs/detail/detail_cubit.dart';
import 'package:lol_app/presentation/blocs/detail/detail_state.dart';
import 'package:lol_app/presentation/blocs/home/home_cubit.dart';
import 'package:lol_app/presentation/blocs/home/home_state.dart';

import '../helpers/fakes.dart';

const zed = ChampionSummary(
  id: 'Zed',
  name: 'Zed',
  imageUrl: '',
  tags: [ChampionTag.assassin],
);
const ashe = ChampionSummary(
  id: 'Ashe',
  name: 'Ashe',
  imageUrl: '',
  tags: [ChampionTag.marksman],
);
const aatrox = ChampionDetail(id: 'Aatrox', name: 'Aatrox', imageUrl: '');

void main() {
  late FakeChampionRepository repository;
  setUp(() => repository = FakeChampionRepository());

  blocTest<HomeCubit, HomeState>(
    'fails, retries and then filters by text and lane',
    build: () => HomeCubit(GetChampions(repository)),
    act: (cubit) async {
      await cubit.loadChampions();
      repository.onChampions = () => const DataSuccess([zed, ashe]);
      await cubit.loadChampions();
      cubit.searchChampion(' ZE ');
    },
    expect:
        () => const [
          // The first loading state equals the initial one, but a cubit always
          // emits its first state.
          HomeState(),
          HomeState(status: HomeStatus.error, failure: Failure.server),
          HomeState(),
          HomeState(status: HomeStatus.success, champions: [zed, ashe]),
          HomeState(
            status: HomeStatus.success,
            champions: [zed, ashe],
            query: ' ZE ',
          ),
        ],
    verify: (cubit) {
      expect(cubit.state.championsIn(Lane.all), [zed]);
      expect(cubit.state.championsIn(Lane.bot), isEmpty);
      expect(cubit.state.copyWith(query: '').championsIn(Lane.all), [
        zed,
        ashe,
      ]);
    },
  );

  blocTest<DetailCubit, DetailState>(
    'loads a champion',
    setUp: () => repository.onDetail = (_) => const DataSuccess(aatrox),
    build: () => DetailCubit(GetChampionDetail(repository)),
    act: (cubit) => cubit.loadChampion('Aatrox'),
    expect: () => const [DetailLoading(), DetailLoaded(aatrox)],
  );

  blocTest<DetailCubit, DetailState>(
    'an empty id is an error instead of loading forever',
    build: () => DetailCubit(GetChampionDetail(repository)),
    act: (cubit) => cubit.loadChampion(''),
    expect: () => const [DetailLoading(), DetailError(Failure.notFound)],
  );

  test('leaving the page while it loads does not throw', () async {
    final answer = Completer<DataState<ChampionDetail>>();
    repository.onDetail = (_) => answer.future;
    final cubit = DetailCubit(GetChampionDetail(repository));
    final loading = cubit.loadChampion('Aatrox');
    await cubit.close();
    answer.complete(const DataSuccess(aatrox));
    await loading;
  });

  test('difficulty lights one bar per level', () {
    expect(Difficulty.fromRating(4), Difficulty.easy);
    expect(Difficulty.fromRating(5), Difficulty.moderate);
    expect(Difficulty.fromRating(7), Difficulty.moderate);
    expect(Difficulty.fromRating(8), Difficulty.hard);
    expect(Difficulty.easy.bars, 1);
    expect(Difficulty.hard.bars, 3);
  });
}
