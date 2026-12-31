import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lol_app/app/config/data_dragon_config.dart';
import 'package:lol_app/app/utils/sound_player.dart';
import 'package:lol_app/domain/models/champion_detail.dart';
import 'package:lol_app/domain/models/champion_summary.dart';
import 'package:lol_app/domain/models/data_state.dart';
import 'package:lol_app/domain/repositories/champion_repository.dart';

String fixture(String name) => File('test/fixtures/$name').readAsStringSync();

/// Answers like Data Dragon with the files in `test/fixtures`.
MockClient dataDragonClient({List<Uri>? requests, String version = '16.1.1'}) =>
    MockClient((request) async {
      requests?.add(request.url);
      final url = request.url;
      http.Response json(String body) =>
          http.Response.bytes(body.codeUnits, 200);
      if (url == DataDragonConfig.versions) return json('["$version","1.0.0"]');
      if (url == DataDragonConfig.champions(version)) {
        return json(fixture('champions.json'));
      }
      if (url == DataDragonConfig.championDetail(version, 'Aatrox')) {
        return json(fixture('champion_aatrox.json'));
      }
      return http.Response('Forbidden', 403);
    });

class SilentSoundPlayer implements SoundPlayer {
  @override
  Future<void> playBackgroundMusic() async {}

  @override
  Future<void> playButtonSound() async {}
}

/// Repository whose answers are set by each test.
class FakeChampionRepository implements ChampionRepository {
  FutureOr<DataState<List<ChampionSummary>>> Function() onChampions =
      () => const DataFailed(Failure.server);
  FutureOr<DataState<ChampionDetail>> Function(String id) onDetail =
      (_) => const DataFailed(Failure.server);

  @override
  Future<DataState<List<ChampionSummary>>> getChampions() async =>
      onChampions();

  @override
  Future<DataState<ChampionDetail>> getChampionDetail(
    String championId,
  ) async => onDetail(championId);
}

/// Makes every network image load a small file instead of failing.
class ImageHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) => _ImageClient();
}

class _ImageClient extends Fake implements HttpClient {
  @override
  bool autoUncompress = true;

  @override
  Future<HttpClientRequest> getUrl(Uri url) async => _ImageRequest();
}

class _ImageRequest extends Fake implements HttpClientRequest {
  @override
  Future<HttpClientResponse> close() async => _ImageResponse();
}

class _ImageResponse extends Fake implements HttpClientResponse {
  static final _bytes = File('assets/img/lol-icon.png').readAsBytesSync();

  @override
  int get statusCode => HttpStatus.ok;

  @override
  int get contentLength => _bytes.length;

  @override
  HttpClientResponseCompressionState get compressionState =>
      HttpClientResponseCompressionState.notCompressed;

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int> event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) => Stream<List<int>>.value(_bytes).listen(onData, onDone: onDone);
}
