import 'package:flutter/widgets.dart';

class IconAppbarContent extends StatelessWidget {
  const IconAppbarContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Image.asset('assets/img/lol-icon.png', fit: BoxFit.contain),
    );
  }
}
