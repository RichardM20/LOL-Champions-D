import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:lol_app/app/config/router.dart';
import 'package:lol_app/app/dependencies/injection.dart';
import 'package:lol_app/app/utils/colors_app.dart';
import 'package:lol_app/presentation/widgets/page_title.dart';

void main() {
  Injector.init(GetIt.instance);
  runApp(MyApp(router: createRouter()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.router});

  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      themeMode: ThemeMode.dark,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: ColorsApp.primaryColor,
        appBarTheme: const AppBarTheme(backgroundColor: ColorsApp.primaryColor),
      ),
      scrollBehavior: const _AppScrollBehavior(),
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      title: PageTitle.appName,
      builder: (context, child) => MediaQuery.withNoTextScaling(child: child!),
    );
  }
}

/// Lets the carousels be dragged with the mouse too, which Flutter leaves out
/// on the web and on desktop.
class _AppScrollBehavior extends MaterialScrollBehavior {
  const _AppScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => PointerDeviceKind.values.toSet();
}
