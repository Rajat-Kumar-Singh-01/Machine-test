import 'dart:io';
import 'package:flutter/material.dart';
import '../app/theme/app_colors.dart';
import '../app/theme/styles.dart';

class CommonWidget {
  static PreferredSizeWidget customAppBar({
    String? title,
    Widget? titleWidget,
    String? subTitle,
    List<Widget>? suffixWidget,
    VoidCallback? onBackPressed,
    TextStyle? titleStyle,
    Color? backgroundColor = AppColors.white,
    bool centerTitle = false,
    var bottom,
    Color? leadingIconColor,
    Widget? leadingWidget,
    double? titleLeftPadding,
  }) {
    return AppBar(
      iconTheme: IconThemeData(color: leadingIconColor),
      centerTitle: centerTitle,
      backgroundColor: backgroundColor,
      bottom: bottom,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      titleSpacing: 0,
      title: Padding(
        padding: EdgeInsets.only(left: titleLeftPadding ?? 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            titleWidget ??
                Text(
                  title ?? "",
                  style: titleStyle ?? Styles.tsBlack3BMedium14(),
                ),
            if (subTitle != null)
              Padding(
                padding: const EdgeInsets.only(top: 2.0),
                child: Text(
                  subTitle,
                  style: Styles.tsBlack3BRegular12Opacity(opacity: 0.6),
                ),
              ),
          ],
        ),
      ),
      actions: suffixWidget,
      actionsPadding: EdgeInsets.only(right: 16),
    );
  }
}
