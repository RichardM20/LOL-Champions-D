import 'dart:async';
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lol_app/app/config/router.dart';
import 'package:lol_app/app/dependencies/injection.dart';
import 'package:lol_app/app/utils/sound_player.dart';
import 'package:lol_app/main.dart';
import 'package:lol_app/presentation/pages/home/widgets/icon_appbar_content.dart';

import '../helpers/fakes.dart';

Future<void> settle(WidgetTester tester) async {
  // The loading GIFs never settle, so advance a fixed time.
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

Future<GoRouter> pumpApp(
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
  final router = createRouter(initialLocation: route);
  await tester.pumpWidget(MyApp(router: router));
  await settle(tester);
  return router;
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

  for (final size in const [
    Size(320, 568),
    Size(390, 844),
    Size(844, 390),
    Size(1440, 900),
    Size(2560, 1200),
  ]) {
    testWidgets('splash and loading are centered in $size', (tester) async {
      final center = Offset(size.width / 2, size.height / 2);
      await pumpApp(tester, route: AppRoutes.splash, size: size);
      final splash = tester.getRect(find.byType(Image));
      expect(splash.center.dx, center.dx);
      expect(splash.width, lessThanOrEqualTo(512));
      expect(tester.getCenter(find.textContaining('Rick')).dx, center.dx);
      await tester.pumpWidget(const SizedBox());

      // It never answers, so the page keeps loading.
      final answer = Completer<http.Response>();
      await pumpApp(
        tester,
        size: size,
        client: MockClient((_) => answer.future),
      );
      final loading = tester.getRect(find.byType(Image));
      expect(loading.center, center);
      expect(loading.width, lessThanOrEqualTo(498));
      // Lets the timeouts of the pending requests run.
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(minutes: 1));
    });
  }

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

  testWidgets('a shared link opens the champion and can go back', (
    tester,
  ) async {
    final router = await pumpApp(tester, route: '/champions/Aatrox');
    expect(find.text('Statistics'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_ios));
    await settle(tester);
    expect(find.text('Choose your champion'), findsOneWidget);
    expect(router.state.uri.path, AppRoutes.home);
  });

  testWidgets('opening a champion changes the address', (tester) async {
    final router = await pumpApp(tester);
    // Anywhere on the card, not only on its button.
    await tester.tapAt(const Offset(180, 400));
    await settle(tester);
    expect(router.state.uri.path, '/champions/Aatrox');
  });

  testWidgets('the slider moves with the keyboard and Enter opens it', (
    tester,
  ) async {
    final router = await pumpApp(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await settle(tester);
    expect(find.textContaining('Ahri'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await settle(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await settle(tester);
    expect(router.state.uri.path, '/champions/Aatrox');
  });

  testWidgets('one wheel gesture moves one champion', (tester) async {
    await pumpApp(tester);
    final mouse = TestPointer(1, PointerDeviceKind.mouse)
      ..hover(const Offset(180, 400));
    for (var i = 0; i < 5; i++) {
      await tester.sendEventToBinding(mouse.scroll(const Offset(0, 40)));
      await tester.pump(const Duration(milliseconds: 20));
    }
    await settle(tester);
    expect(find.textContaining('Ahri'), findsOneWidget);
  });

  testWidgets('the slider can be dragged with the mouse', (tester) async {
    await pumpApp(tester);
    await tester.drag(
      find.byType(PageView).last,
      const Offset(-250, 0),
      kind: PointerDeviceKind.mouse,
    );
    await settle(tester);
    expect(find.textContaining('Ahri'), findsOneWidget);
  });

  testWidgets('wide screens put the story beside the abilities', (
    tester,
  ) async {
    await pumpApp(
      tester,
      size: const Size(1440, 900),
      route: AppRoutes.detailOf('Aatrox'),
    );
    final abilities = tester.getTopLeft(find.text('Abilities'));
    final about = tester.getTopLeft(find.text('About'));
    expect(about.dy, abilities.dy);
    expect(about.dx, greaterThan(abilities.dx));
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
    await pumpApp(tester, route: AppRoutes.detailOf('Nobody'));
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
    Size(2560, 1440),
  ]) {
    testWidgets('fits in ${size.width}x${size.height}', (tester) async {
      await pumpApp(tester, size: size);
      expect(find.textContaining('Aatrox'), findsWidgets);
      if (size.height > 500) {
        // The header leaves room for the logo above the title.
        expect(
          tester.getSize(find.byType(IconAppbarContent)).height,
          greaterThan(40),
        );
      }
      await tester.pumpWidget(const SizedBox());
      await pumpApp(tester, size: size, route: AppRoutes.detailOf('Aatrox'));
      expect(find.text('Abilities'), findsOneWidget);
    });
  }
}
