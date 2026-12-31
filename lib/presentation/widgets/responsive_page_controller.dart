import 'package:flutter/material.dart';

/// Owns a [PageController] whose viewport fraction depends on the available
/// width. The controller is only replaced when that fraction changes, and the
/// current page is kept.
mixin ResponsivePageController<T extends StatefulWidget> on State<T> {
  PageController? _controller;
  int currentPage = 0;

  PageController controllerFor(double viewportFraction) {
    final current = _controller;
    if (current != null && current.viewportFraction == viewportFraction) {
      return current;
    }
    if (current != null) {
      // The page view still uses the old controller until this frame ends.
      WidgetsBinding.instance.addPostFrameCallback((_) => current.dispose());
    }
    return _controller = PageController(
      initialPage: currentPage,
      viewportFraction: viewportFraction,
      keepPage: false,
    );
  }

  void onPageChanged(int page) => setState(() => currentPage = page);

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
}
