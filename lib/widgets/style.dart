import 'package:flutter/material.dart';

 class Styles{
  Styles({required this.textTheme});

  final TextTheme textTheme;
  
  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xff535a92),
      surfaceTint: Color(0xff535a92),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xffdfe0ff),
      onPrimaryContainer: Color(0xff3b4279),
      secondary: Color(0xff5b5d72),
      onSecondary: Color(0xffffffff),
      secondaryContainer: Color(0xffe0e1f9),
      onSecondaryContainer: Color(0xff434559),
      tertiary: Color(0xff755086),
      onTertiary: Color(0xffffffff),
      tertiaryContainer: Color(0xfff6d9ff),
      onTertiaryContainer: Color(0xff5b396c),
      error: Color(0xffba1a1a),
      onError: Color(0xffffffff),
      errorContainer: Color(0xffffdad6),
      onErrorContainer: Color(0xff93000a),
      surface: Color(0xfffbf8ff),
      onSurface: Color(0xff1b1b21),
      onSurfaceVariant: Color(0xff46464f),
      outline: Color(0xff777680),
      outlineVariant: Color(0xffc7c5d0),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xff303036),
      inversePrimary: Color(0xffbcc2ff),
      primaryFixed: Color(0xffdfe0ff),
      onPrimaryFixed: Color(0xff0d154b),
      primaryFixedDim: Color(0xffbcc2ff),
      onPrimaryFixedVariant: Color(0xff3b4279),
      secondaryFixed: Color(0xffe0e1f9),
      onSecondaryFixed: Color(0xff181a2c),
      secondaryFixedDim: Color(0xffc4c5dd),
      onSecondaryFixedVariant: Color(0xff434559),
      tertiaryFixed: Color(0xfff6d9ff),
      onTertiaryFixed: Color(0xff2c0b3e),
      tertiaryFixedDim: Color(0xffe2b7f4),
      onTertiaryFixedVariant: Color(0xff5b396c),
      surfaceDim: Color(0xffdbd9e0),
      surfaceBright: Color(0xfffbf8ff),
      surfaceContainerLowest: Color(0xffffffff),
      surfaceContainerLow: Color(0xfff5f2fa),
      surfaceContainer: Color(0xffefedf4),
      surfaceContainerHigh: Color(0xffe9e7ef),
      surfaceContainerHighest: Color(0xffe4e1e9),
    );
  }

  // ThemeData light() {
  //   return theme(lightScheme());
  // }

  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xffbcc2ff),
      surfaceTint: Color(0xffbcc2ff),
      onPrimary: Color(0xff242b61),
      primaryContainer: Color(0xff3b4279),
      onPrimaryContainer: Color(0xffdfe0ff),
      secondary: Color(0xffc4c5dd),
      onSecondary: Color(0xff2d2f42),
      secondaryContainer: Color(0xff434559),
      onSecondaryContainer: Color(0xffe0e1f9),
      tertiary: Color(0xffe2b7f4),
      onTertiary: Color(0xff432254),
      tertiaryContainer: Color(0xff5b396c),
      onTertiaryContainer: Color(0xfff6d9ff),
      error: Color(0xffffb4ab),
      onError: Color(0xff690005),
      errorContainer: Color(0xff93000a),
      onErrorContainer: Color(0xffffdad6),
      surface: Color(0xff131318),
      onSurface: Color(0xffe4e1e9),
      onSurfaceVariant: Color(0xffc7c5d0),
      outline: Color(0xff90909a),
      outlineVariant: Color(0xff46464f),
      shadow: Color(0xff000000),
      scrim: Color(0xff000000),
      inverseSurface: Color(0xffe4e1e9),
      inversePrimary: Color(0xff535a92),
      primaryFixed: Color(0xffdfe0ff),
      onPrimaryFixed: Color(0xff0d154b),
      primaryFixedDim: Color(0xffbcc2ff),
      onPrimaryFixedVariant: Color(0xff3b4279),
      secondaryFixed: Color(0xffe0e1f9),
      onSecondaryFixed: Color(0xff181a2c),
      secondaryFixedDim: Color(0xffc4c5dd),
      onSecondaryFixedVariant: Color(0xff434559),
      tertiaryFixed: Color(0xfff6d9ff),
      onTertiaryFixed: Color(0xff2c0b3e),
      tertiaryFixedDim: Color(0xffe2b7f4),
      onTertiaryFixedVariant: Color(0xff5b396c),
      surfaceDim: Color(0xff131318),
      surfaceBright: Color(0xff39393f),
      surfaceContainerLowest: Color(0xff0d0e13),
      surfaceContainerLow: Color(0xff1b1b21),
      surfaceContainer: Color(0xff1f1f25),
      surfaceContainerHigh: Color(0xff29292f),
      surfaceContainerHighest: Color(0xff34343a),
    );
  }
  // ThemeData dark() {
  //   return theme(darkScheme());
  // }
}
