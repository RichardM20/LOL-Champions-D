import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lol_app/app/config/data_dragon_config.dart';
import 'package:lol_app/data/datasources/remote/data_dragon_service.dart';
import 'package:lol_app/data/repositories/champion_repository_impl.dart';
import 'package:lol_app/domain/models/champion_detail.dart';
import 'package:lol_app/domain/models/champion_summary.dart';
import 'package:lol_app/domain/models/data_state.dart';

import '../helpers/fakes.dart';

ChampionRepositoryImpl repositoryWith(
  http.Client client, {
  Duration timeout = const Duration(seconds: 1),
}) => ChampionRepositoryImpl(DataDragonService(client, timeout: timeout));

void main() {
  group('champion list', () {
    test('reads every champion, also with unknown sprites', () async {
      final result = await repositoryWith(dataDragonClient()).getChampions();

      final champions = (result as DataSuccess<List<ChampionSummary>>).data;
      expect(champions, hasLength(6));
      expect(champions[3].id, 'AurelionSol');
      expect(champions[3].name, 'Aurelion Sol');
      expect(champions[1].tags, [ChampionTag.mage, ChampionTag.assassin]);
      expect(
        champions.first.imageUrl,
        '${DataDragonConfig.baseUrl}/cdn/img/champion/splash/Aatrox_0.jpg',
      );
    });

    test('ignores tags it does not know and missing optional fields', () async {
      final result =
          await repositoryWith(
            MockClient(
              (_) async => http.Response(
                '{"data":{"New":{"id":"New","tags":["Wizard","Tank"]}}}',
                200,
              ),
            ),
          ).getChampions();

      final champion =
          (result as DataSuccess<List<ChampionSummary>>).data.single;
      expect(champion.name, 'New');
      expect(champion.tags, [ChampionTag.tank]);
    });

    test('uses the spelling of the Fiddlesticks images', () {
      expect(
        DataDragonConfig.splashImage('Fiddlesticks', skin: 27),
        endsWith('/FiddleSticks_27.jpg'),
      );
    });

    test('looks up the version once and only uses https', () async {
      final requests = <Uri>[];
      final repository = repositoryWith(dataDragonClient(requests: requests));
      await repository.getChampions();
      await repository.getChampions();

      expect(requests.where((u) => u == DataDragonConfig.versions).length, 1);
      expect(requests.every((u) => u.isScheme('https')), isTrue);
    });

    test('uses the fallback version if the lookup fails', () async {
      final result =
          await repositoryWith(
            MockClient((request) async {
              if (request.url ==
                  DataDragonConfig.champions(
                    DataDragonConfig.fallbackVersion,
                  )) {
                return http.Response('{"data":{}}', 200);
              }
              return http.Response('', 500);
            }),
          ).getChampions();

      expect(result, isA<DataSuccess<List<ChampionSummary>>>());
    });
  });

  group('champion detail', () {
    test('reads decimals in the costs and cleans the markup', () async {
      final result = await repositoryWith(
        dataDragonClient(),
      ).getChampionDetail('Aatrox');

      final champion = (result as DataSuccess<ChampionDetail>).data;
      expect(champion.info.attack, 8);
      // The color variant in the fixture is left out.
      expect(champion.skins, hasLength(5));
      expect(champion.skins.last.imageUrl, endsWith('/Aatrox_7.jpg'));
      final spell = champion.spells.first;
      expect(spell.cooldown, [14, 12, 10, 8.5, 6]);
      expect(spell.imageUrl, endsWith('/cdn/16.1.1/img/spell/AatroxQ.png'));
      expect(
        spell.description,
        'Aatrox slams his greatsword down.\nEach swing hits an area.',
      );
      expect(
        spell.tooltip,
        'Deals {{ qdamage }} physical damage.\n\nCan be Recast twice.',
      );
    });

    test('a champion that does not exist is not found', () async {
      final result = await repositoryWith(
        dataDragonClient(),
      ).getChampionDetail('Nobody');
      expect(result, const DataFailed<ChampionDetail>(Failure.notFound));
    });
  });

  group('failures', () {
    final cases = <String, (Future<http.Response> Function(), Failure)>{
      'no internet': (
        () async => throw const SocketException('offline'),
        Failure.connection,
      ),
      'untrusted network': (
        () async => throw const HandshakeException('portal'),
        Failure.connection,
      ),
      'timeout': (() => Completer<http.Response>().future, Failure.connection),
      'server error': (() async => http.Response('', 503), Failure.server),
      'not JSON': (
        () async => http.Response('<html>', 200),
        Failure.invalidData,
      ),
      'other JSON': (() async => http.Response('[]', 200), Failure.invalidData),
    };
    cases.forEach((name, value) {
      test('$name is ${value.$2.name}', () async {
        final repository = repositoryWith(
          MockClient((_) => value.$1()),
          timeout: const Duration(milliseconds: 20),
        );
        expect(
          await repository.getChampions(),
          DataFailed<List<ChampionSummary>>(value.$2),
        );
      });
    });
  });
}
