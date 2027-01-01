import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lol_app/app/utils/colors_app.dart';

/// Names the browser tab after [title] while its page is the one on screen.
class PageTitle extends StatefulWidget {
  const PageTitle({super.key, this.title, required this.child});

  static const String appName = 'LOL Champions D';

  final String? title;
  final Widget child;

  @override
  State<PageTitle> createState() => _PageTitleState();
}

class _PageTitleState extends State<PageTitle> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Runs again when the page above this one is closed.
    if (!(ModalRoute.of(context)?.isCurrent ?? true)) return;
    final title = widget.title;
    unawaited(
      SystemChrome.setApplicationSwitcherDescription(
        ApplicationSwitcherDescription(
          label:
              title == null
                  ? PageTitle.appName
                  : '$title | ${PageTitle.appName}',
          primaryColor: ColorsApp.primaryColor.toARGB32(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
