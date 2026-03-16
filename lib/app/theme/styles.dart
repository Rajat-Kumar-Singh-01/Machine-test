import 'package:flutter/material.dart';
import 'app_colors.dart';

class Styles {
  Styles._privateConstructor();

  static tsWhiteRegular14({String? fontFamily}) => TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.w400,
    fontSize: 14.0,
    fontFamily: fontFamily,
  );

  static tsGrey69Regular12({String? fontFamily}) => TextStyle(
    color: AppColors.grey69,
    fontWeight: FontWeight.w400,
    fontSize: 12.0,
    fontFamily: fontFamily,
  );

  static tsBlack22Regular14({String? fontFamily}) => TextStyle(
    color: AppColors.black22,
    fontWeight: FontWeight.w400,
    fontSize: 14.0,
    fontFamily: fontFamily,
  );

  static tsBlack3BRegular12Opacity({
    String? fontFamily,
    double opacity = 0.8,
  }) => TextStyle(
    color: AppColors.black3B.withOpacity(opacity),
    fontWeight: FontWeight.w400,
    fontSize: 12.0,
    fontFamily: fontFamily,
  );

  static tsWhiteRegular12({String? fontFamily}) => TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.w400,
    fontSize: 12.0,
    fontFamily: fontFamily,
  );

  static tsGreyCCRegular12({String? fontFamily}) => TextStyle(
    color: AppColors.greyCC,
    fontWeight: FontWeight.w400,
    fontSize: 12.0,
    fontFamily: fontFamily,
  );

  static tsWhiteMedium14({String? fontFamily}) => TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.w500,
    fontSize: 14.0,
    fontFamily: fontFamily,
  );

  static tsBlack3BMedium14({String? fontFamily}) => TextStyle(
    color: AppColors.black3B,
    fontWeight: FontWeight.w500,
    fontSize: 14.0,
    fontFamily: fontFamily,
  );

  static tsBlack8CRegular12({String? fontFamily}) => TextStyle(
    color: AppColors.black8C,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    fontFamily: fontFamily,
  );

  static tsGrey62Medium12({String? fontFamily}) => TextStyle(
    color: AppColors.grey62,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    fontFamily: fontFamily,
  );
}
