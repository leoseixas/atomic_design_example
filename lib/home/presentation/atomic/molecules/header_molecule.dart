import 'package:flutter/material.dart';

import '../../../../shared/helpers/design_system/app_colors.dart';
import '../../../../shared/helpers/design_system/app_text_styles.dart';

class HeaderMolecule extends StatelessWidget {
  const HeaderMolecule({
    required this.title,
    this.backgroudColor = AppColors.primary,
  });

  final String title;
  final Color backgroudColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 16),
      color: backgroudColor,
      child: Center(
        child: Text(
          title,
          style: AppTextStyles.lato.regular.s13.copyWith(color: Colors.white),
        ),
      ),
    );
  }
}
