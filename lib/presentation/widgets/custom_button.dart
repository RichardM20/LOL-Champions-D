import 'package:flutter/material.dart';
import 'package:lol_app/presentation/widgets/tap_target.dart';

class CornerButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final Widget? icon;
  final bool decorated;
  final double? height;
  final double? width;
  const CornerButton({
    super.key,
    required this.label,
    this.onTap,
    this.icon,
    this.decorated = true,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return TapTarget(
      label: label,
      onTap: onTap,
      child: Container(
        height: height ?? 65,
        width: width ?? 65,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            bottomRight: Radius.circular(10),
            topLeft: Radius.circular(10),
          ),
          boxShadow:
              !decorated
                  ? []
                  : [
                    const BoxShadow(
                      color: Colors.black26,
                      blurRadius: 15,
                      offset: Offset(-6, -0),
                    ),
                  ],
          gradient: LinearGradient(
            colors: [Colors.amber.shade600, Colors.amberAccent],
            begin: Alignment.centerRight,
            end: Alignment.centerLeft,
          ),
        ),
        child: Transform.translate(
          offset: const Offset(2.5, 0),
          child: icon ?? const Icon(Icons.arrow_forward_ios_outlined),
        ),
      ),
    );
  }
}
