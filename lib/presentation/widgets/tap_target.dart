import 'package:flutter/material.dart';

/// Makes [child] work as a button with a finger, a mouse, the keyboard and a
/// screen reader. It only adds a border, while the keyboard focus is on it.
class TapTarget extends StatefulWidget {
  const TapTarget({
    super.key,
    required this.label,
    required this.onTap,
    required this.child,
  });

  /// What a screen reader says.
  final String label;

  /// Null disables it.
  final VoidCallback? onTap;
  final Widget child;

  @override
  State<TapTarget> createState() => _TapTargetState();
}

class _TapTargetState extends State<TapTarget> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final onTap = widget.onTap;
    return Semantics(
      button: true,
      enabled: onTap != null,
      label: widget.label,
      excludeSemantics: true,
      onTap: onTap,
      child: FocusableActionDetector(
        enabled: onTap != null,
        mouseCursor:
            onTap == null ? MouseCursor.defer : SystemMouseCursors.click,
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) => onTap?.call(),
          ),
        },
        onShowFocusHighlight: (focused) => setState(() => _focused = focused),
        child: GestureDetector(
          onTap: onTap,
          child: DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              border:
                  _focused ? Border.all(color: Colors.white, width: 2) : null,
            ),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
