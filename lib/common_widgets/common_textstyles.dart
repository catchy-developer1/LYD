import 'package:flutter/material.dart';
import 'package:locate_your_dentist/common_widgets/color_code.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';

class AppTextStyles {
  static double _scaleText(BuildContext context, double fontSize) {
    double screenWidth = MediaQuery.of(context).size.width;
    return fontSize * (screenWidth / 375);
  }
  static TextStyle headline1(BuildContext context, {Color? color}) {
    return TextStyle(
      fontSize: _scaleText(context, 27),
      fontWeight: FontWeight.bold,      color: color ?? AppColors.black,

    );
  }
  // Headline Style
  static TextStyle headline(BuildContext context, {Color? color}) {
    return TextStyle(
      fontSize: _scaleText(context, 22),
      fontWeight: FontWeight.bold,      color: color ?? AppColors.black,

    );
  }

  // Subtitle Style
  static TextStyle subtitle(BuildContext context, {Color? color}) {
    return TextStyle(
      fontSize: _scaleText(context, 18),
      fontWeight: FontWeight.w600,
      color:color?? Colors.black87,
    );
  }

  // Body Text Style
  static TextStyle body(BuildContext context, {Color?color,  FontWeight? fontWeight,
  }) {
    return TextStyle(
      fontSize: _scaleText(context, 14),
      color:color?? Colors.black87,    fontWeight: fontWeight ?? FontWeight.normal
    );
  }

  // Caption Style
  // static TextStyle caption(BuildContext context, {Color? color,FontWeight? fontWeight}) {
  //   return TextStyle(
  //     fontSize: _scaleText(context, 12),
  //     color:color?? Colors.grey.shade500,fontWeight:fontWeight??FontWeight.normal
  //
  //   );
  // }
  static TextStyle caption(
      BuildContext context, {
        Color? color,
        FontWeight? fontWeight,
        double? height,
      }) {
    return GoogleFonts.roboto(
      fontSize: _scaleText(context, 12),
      color: color ?? AppColors.black,
      height: height ?? 1.0,
      fontWeight: fontWeight ?? FontWeight.w500,
    );
  }


}
