/// Addresses of Data Dragon, the public CDN where Riot Games publishes the
/// League of Legends data and images. It does not need an API key.
abstract final class DataDragonConfig {
  static const String baseUrl = 'https://ddragon.leagueoflegends.com';
  static const String language = 'en_US';

  /// Data version used when the latest one cannot be looked up.
  static const String fallbackVersion = '16.24.1';

  static Uri get versions => Uri.parse('$baseUrl/api/versions.json');

  static Uri champions(String version) =>
      Uri.parse('$baseUrl/cdn/$version/data/$language/champion.json');

  static Uri championDetail(String version, String id) => Uri.parse(
    '$baseUrl/cdn/$version/data/$language/champion/'
    '${Uri.encodeComponent(id)}.json',
  );

  static String splashImage(String championId, {int skin = 0}) {
    final name = _splashNames[championId] ?? championId;
    return '$baseUrl/cdn/img/champion/splash/${name}_$skin.jpg';
  }

  /// Champions whose splash images are not published under their own id. The
  /// newest Fiddlesticks skins only exist with this other spelling.
  static const _splashNames = {'Fiddlesticks': 'FiddleSticks'};

  static String spellImage(String version, String fileName) =>
      '$baseUrl/cdn/$version/img/spell/$fileName';
}
