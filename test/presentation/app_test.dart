import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lol_app/app/config/router.dart';
import 'package:lol_app/app/dependencies/injection.dart';
import 'package:lol_app/app/utils/sound_player.dart';
import 'package:lol_app/main.dart';

import '../helpers/fakes.dart';

Future<void> settle(WidgetTester tester) async {
  // The loading GIFs never settle, so advance a fixed time.
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

Future<void> pumpApp(
  WidgetTester tester, {
  String route = AppRoutes.home,
  Size size = const Size(360, 690),
  http.Client? client,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final getIt = GetIt.instance..allowReassignment = true;
  Injector.init(getIt);
  getIt
    ..registerSingleton<SoundPlayer>(SilentSoundPlayer())
    ..registerSingleton<http.Client>(client ?? dataDragonClient());
  await tester.pumpWidget(MyApp(router: createRouter(initialLocation: route)));
  await settle(tester);
}

void main() {
  // With the real fonts the texts take the same room as in the app.
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    HttpOverrides.global = ImageHttpOverrides();
    for (final name in [
      'Riot-Bold.otf',
      'Riot-Medium.otf',
      'Riot-Regular.ttf',
    ]) {
      final loader = FontLoader(name.split('.').first)
        ..addFont(rootBundle.load('assets/fonts/$name'));
      await loader.load();
    }
  });
  tearDown(GetIt.instance.reset);

  testWidgets('splash opens the champion list', (tester) async {
    await pumpApp(tester, route: AppRoutes.splash);
    await tester.pump(const Duration(seconds: 2));
    await settle(tester);
    expect(find.text('Choose your champion'), findsOneWidget);
    expect(find.textContaining('Aatrox'), findsOneWidget);
  });

  testWidgets('search, no results and back to the full list', (tester) async {
    await pumpApp(tester);
    await tester.enterText(find.byType(TextFormField), 'zed');
    await settle(tester);
    expect(find.textContaining('Zed'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'nobody');
    await settle(tester);
    expect(find.textContaining('Data not found'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), '');
    await settle(tester);
    expect(find.textContaining('Aatrox'), findsOneWidget);
  });

  testWidgets('a search starts from its first result', (tester) async {
    await pumpApp(tester);
    for (var i = 0; i < 3; i++) {
      await tester.fling(
        find.byType(PageView).last,
        const Offset(-300, 0),
        900,
      );
      await settle(tester);
    }
    expect(find.textContaining('Aurelion Sol'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'a');
    await settle(tester);
    expect(find.textContaining('Aatrox'), findsOneWidget);
  });

  testWidgets('opens a champion, an ability and goes back', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byIcon(Icons.arrow_forward_ios_outlined).first);
    await settle(tester);
    expect(find.text('Statistics'), findsOneWidget);
    expect(find.text('Easy'), findsOneWidget);

    await tester.tapAt(const Offset(60, 330));
    await settle(tester);
    expect(find.textContaining('The Darkin Blade'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.keyboard_arrow_down_rounded));
    await settle(tester);
    expect(find.textContaining('The Darkin Blade'), findsNothing);

    await tester.tap(find.byIcon(Icons.arrow_back_ios));
    await settle(tester);
    expect(find.text('Choose your champion'), findsOneWidget);
  });

  testWidgets('skin arrows move through the skins', (tester) async {
    await pumpApp(tester, route: AppRoutes.detailOf('Aatrox'));
    await tester.ensureVisible(find.byIcon(Icons.arrow_forward_ios_sharp));
    await settle(tester);
    await tester.tap(find.byIcon(Icons.arrow_forward_ios_sharp));
    await settle(tester);
    expect(find.text('Justicar Aatrox'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_ios_new));
    await settle(tester);
    expect(find.text('default'), findsOneWidget);
  });

  testWidgets('without internet it shows the error and can retry', (
    tester,
  ) async {
    var online = false;
    final server = dataDragonClient();
    await pumpApp(
      tester,
      client: MockClient((request) async {
        if (!online) throw http.ClientException('offline');
        return http.Response.fromStream(
          await server.send(http.Request('GET', request.url)),
        );
      }),
    );
    expect(find.textContaining('Could not connect'), findsOneWidget);
    online = true;
    await tester.tap(find.text('Try again'));
    await settle(tester);
    expect(find.textContaining('Aatrox'), findsOneWidget);
  });

  testWidgets('unknown champions and routes show a message', (tester) async {
    await pumpApp(tester, route: AppRoutes.detail);
    expect(find.textContaining('not available'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await pumpApp(tester, route: '/nowhere');
    expect(find.text('Page not found'), findsOneWidget);
    await tester.tap(find.text('Go to champions'));
    await settle(tester);
    expect(find.text('Choose your champion'), findsOneWidget);
  });

  testWidgets('keeps the page when the window changes size', (tester) async {
    await pumpApp(tester);
    await tester.fling(find.byType(PageView).last, const Offset(-300, 0), 900);
    await settle(tester);
    expect(find.textContaining('Ahri'), findsOneWidget);
    tester.view.physicalSize = const Size(690, 800);
    await settle(tester);
    tester.view.physicalSize = const Size(360, 690);
    await settle(tester);
    expect(find.textContaining('Ahri'), findsOneWidget);
    expect(find.textContaining('Aatrox'), findsNothing);
  });

  // An overflow in any of these sizes fails the test.
  for (final size in const [
    Size(320, 568),
    Size(360, 690),
    Size(430, 932),
    Size(740, 360),
    Size(1024, 1366),
    Size(1440, 900),
  ]) {
    testWidgets('fits in ${size.width}x${size.height}', (tester) async {
      await pumpApp(tester, size: size);
      expect(find.textContaining('Aatrox'), findsWidgets);
      await tester.pumpWidget(const SizedBox());
      await pumpApp(tester, size: size, route: AppRoutes.detailOf('Aatrox'));
      expect(find.text('Abilities'), findsOneWidget);
    });
  }
}
