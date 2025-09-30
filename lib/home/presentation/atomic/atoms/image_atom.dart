import 'package:flutter/material.dart';

import '../../../../shared/helpers/design_system/app_colors.dart';

class ImageAtom extends StatelessWidget {
  const ImageAtom({required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image,
      color: AppColors.secondary,
      height: 56,
      width: 56,
    );
  }
}
