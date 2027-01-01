import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:lol_app/app/config/data_dragon_config.dart';

/// The server answered with a status other than 200.
class HttpStatusException implements Exception {
  const HttpStatusException(this.statusCode);

  final int statusCode;

  @override
  String toString() => 'HttpStatusException: $statusCode';
}

/// The server could not be reached or took too long to answer.
class ConnectionException implements Exception {
  const ConnectionException(this.cause);

  final Object cause;

  @override
  String toString() => 'ConnectionException: $cause';
}

/// Downloads JSON from Data Dragon. It only knows about HTTP: turning the
/// JSON into models and the errors into failures is up to the repository.
class DataDragonService {
  DataDragonService(this._client, {this.timeout = const Duration(seconds: 15)});

  final http.Client _client;
  final Duration timeout;

  String? _latestVersion;

  /// Files already downloaded in this session. Their address includes the data
  /// version, so they do not go stale.
  final Map<Uri, Object?> _downloaded = {};

  /// Latest published data version, looked up once per session. Falls back to
  /// [DataDragonConfig.fallbackVersion] if the lookup fails.
  Future<String> getVersion() async {
    final known = _latestVersion;
    if (known != null) return known;
    try {
      final versions = await _getJson(DataDragonConfig.versions) as List;
      return _latestVersion = versions.first as String;
    } catch (_) {
      return DataDragonConfig.fallbackVersion;
    }
  }

  Future<Map<String, dynamic>> getChampions(String version) async =>
      await _getJson(DataDragonConfig.champions(version))
          as Map<String, dynamic>;

  Future<Map<String, dynamic>> getChampionDetail(
    String version,
    String championId,
  ) async =>
      await _getJson(DataDragonConfig.championDetail(version, championId))
          as Map<String, dynamic>;

  Future<Object?> _getJson(Uri uri) async {
    if (_downloaded.containsKey(uri)) return _downloaded[uri];
    final http.Response response;
    try {
      response = await _client.get(uri).timeout(timeout);
    } on Exception catch (e) {
      throw ConnectionException(e);
    }
    if (response.statusCode != 200) {
      throw HttpStatusException(response.statusCode);
    }
    return _downloaded[uri] = jsonDecode(utf8.decode(response.bodyBytes));
  }
}
