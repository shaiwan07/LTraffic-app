import 'package:flutter/material.dart';

import 'colors.dart';

class MThemeData {
  static ThemeData themeData() {
    return ThemeData(
      fontFamily: 'Poppins',
      //fontFamily: 'SFUI',
      primaryColor: primaryColor,
      secondaryHeaderColor: primaryColor,
      hintColor: primaryColor,
      focusColor: primaryColor,
      hoverColor: primaryColor,
      highlightColor: primaryColor,
      unselectedWidgetColor: primaryColor,
      cardColor: primary3Color,
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: primaryColor,
        selectionColor: primaryColor.withOpacity(0.3),
      ),
      colorScheme: ColorScheme.fromSwatch(
        primarySwatch: Colors.green,
        accentColor: primaryColor,
        backgroundColor: primary3Color,
      ).copyWith(
        primary: primaryColor,
        secondary: primaryColor,
        onPrimary: primary3Color,
        onSecondary: primary3Color,
      ),
    );
  }
}
