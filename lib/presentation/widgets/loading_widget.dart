import 'package:flutter/material.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  /// Color of the edges of the GIF, so that it has no visible frame.
  static const Color _background = Color(0xFF040A14);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: Center(
        // Shrinks on small screens, but never grows over its own size.
        child: Image.asset('assets/img/lol-loading.gif', fit: BoxFit.scaleDown),
      ),
    );
  }
}
