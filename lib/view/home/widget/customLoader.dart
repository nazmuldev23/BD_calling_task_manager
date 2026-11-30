import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../../constant/colors.dart';

class CustomLoader extends StatelessWidget {
  final double size;

  const CustomLoader({
    super.key,
    this.size = 30,
  });

  @override
  Widget build(BuildContext context) {
    return SpinKitFadingFour(
      color: AppColors.primaryColor,
      size: size,
    );
  }
}