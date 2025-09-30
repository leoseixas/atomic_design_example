import 'package:flutter/material.dart';

import '../../../../shared/helpers/design_system/app_text_styles.dart';

class TextWithOverflowAtom extends StatelessWidget {
  const TextWithOverflowAtom({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTextStyles.lato.semiBold.s15,
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
    );
  }
}
