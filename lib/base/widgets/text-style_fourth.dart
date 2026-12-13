

import 'package:flutter/material.dart';

import '../res/styles/app_styles.dart';

class TextStyleForth extends StatelessWidget {
  final String text;
  final bool? isColor;
  final TextAlign? align;
  const TextStyleForth({super.key, required this.text, this.isColor, this.align});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style:
        isColor == null
          ? AppStyles.headLineStyle4.copyWith(color: Colors.white)
          : AppStyles.headLineStyle4.copyWith(color: Colors.grey),
        textAlign: align,
    );
  }
}
