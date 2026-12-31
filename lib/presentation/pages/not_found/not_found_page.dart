import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lol_app/app/config/router.dart';
import 'package:lol_app/presentation/widgets/error_view.dart';

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ErrorView(
      message: 'Page not found',
      actionLabel: 'Go to champions',
      onAction: () => context.go(AppRoutes.home),
    );
  }
}
