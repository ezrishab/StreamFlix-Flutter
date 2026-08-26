import 'package:flutter/material.dart';

class AppDimensions {
  AppDimensions._();

  static const double paddingXS = 2.0;
  static const double paddingS = 4.0;
  static const double paddingM = 8.0;
  static const double paddingL = 12.0;
  static const double paddingXL = 16.0;
  static const double paddingXXL = 24.0;
  static const double paddingXXXL = 32.0;

  static const double borderRadiusS = 4.0;
  static const double borderRadiusM = 8.0;
  static const double borderRadiusL = 12.0;
  static const double borderRadiusXL = 16.0;

  static const double posterWidth = 110.0;
  static const double posterHeight = 165.0;
  static const double posterAspectRatio = 2 / 3;

  static const double widePosterWidth = 160.0;
  static const double widePosterHeight = 90.0;
  static const double widePosterAspectRatio = 16 / 9;

  static const double bannerHeight = 420.0;
  static const double topBarHeight = 56.0;

  static const double iconSizeS = 16.0;
  static const double iconSizeM = 24.0;
  static const double iconSizeL = 32.0;

  static const double categoryRowHeight = 200.0;
  static const double topTenRowHeight = 200.0;
  static const double continueWatchingHeight = 180.0;
  static const double thumbnailHeight = 130.0;

  static const double searchBarHeight = 44.0;

  static double screenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;
  static double screenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;
  static double topPadding(BuildContext context) =>
      MediaQuery.of(context).padding.top;
}
