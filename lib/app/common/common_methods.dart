import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


import 'colors.dart';

class CommonMethods {
  static const String cur = '\$';

  static void unFocsKeyBoard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  static Widget textViewLinearGradient({String? text,
    bool? value,
    TextStyle? style,
    bool primaryColor = false,
  }) =>
      Center(
        child: GradientWidget(
          text: text,
          style: style ??
              Theme
                  .of(Get.context!)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
          gradient: value ?? true
              ? primaryColor
              ? commonLinearGradientViewPrimary(context: Get.context!)
              : commonLinearGradientView(context: Get.context!)
              : primaryColor
              ? commonLinearGradientViewBlack(context: Get.context!)
              : commonLinearGradientViewGrey(context: Get.context!),
        ),
      );

  static LinearGradient commonLinearGradientViewPrimary(
      {required BuildContext context}) =>
      LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          primaryLiteColor,     // primaryColor
          primaryColor,     // primaryLiteColor
        ],
      );

  static LinearGradient commonLinearGradientView(
      {required BuildContext context}) =>
      LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          primaryLiteColor,     // primaryColor
          primaryColor,     // primaryLiteColor
        ],
      );

  static LinearGradient commonLinearGradientViewBlack(
      {required BuildContext context}) =>
      const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          primaryLiteColor,     // primaryColor
          primaryColor,     // primaryLiteColor
        ],
      );

  static LinearGradient commonLinearGradientViewGrey(
      {required BuildContext context}) =>
      LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          primaryLiteColor,     // primaryColor
          primaryColor,     // primaryLiteColor
        ],
      );
}

  class GradientWidget extends StatelessWidget {
  const GradientWidget({
    super.key,
    this.text,
    required this.gradient,
    this.style,
    this.child,
  });

  final String? text;
  final TextStyle? style;
  final Widget? child;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: child ?? Text(text ?? '', style: style),
    );
  }
}
