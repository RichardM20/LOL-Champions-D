import 'package:flutter/material.dart';
import 'package:lol_app/app/utils/font_app.dart';
import 'package:lol_app/domain/models/data_state.dart';

/// Full screen message with an optional action, such as trying again.
class ErrorView extends StatelessWidget {
  const ErrorView({
    super.key,
    required this.message,
    this.actionLabel = 'Try again',
    this.onAction,
  });

  ErrorView.failure(Failure failure, {super.key, this.onAction})
    : message = switch (failure) {
        Failure.connection =>
          'Could not connect. Check your internet connection.',
        Failure.notFound => 'This information is not available.',
        Failure.server => 'The server is not available right now.',
        Failure.invalidData => 'The information could not be read.',
      },
      actionLabel = 'Try again';

  final String message;
  final String actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final canGoBack = Navigator.canPop(context);
    return Scaffold(
      appBar: canGoBack ? AppBar(leading: const BackButton()) : null,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 24,
            children: [
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: FontFamilyApp.bold,
                  fontSize: 15,
                  color: Colors.amber,
                ),
              ),
              if (onAction != null)
                OutlinedButton(
                  onPressed: onAction,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.amber,
                    side: const BorderSide(color: Colors.amber),
                  ),
                  child: Text(actionLabel),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
