import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_style.dart';

class AppTheme {
  AppTheme._();

  static ThemeData theme = ThemeData(
      radioTheme: RadioThemeData(
          fillColor: MaterialStateProperty
              .all(
              AppColors
                  .purpleColor)),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: MaterialStateProperty
            .all(
            AppColors.purpleColor),
        crossAxisMargin: -9,
        // mainAxisMargin: 10,
        // minThumbLength: 200,
        trackColor: MaterialStateProperty
            .all(
          AppColors.purpleColor,),
      ),
      unselectedWidgetColor: Colors
          .white,
      colorScheme: ThemeData
          .light()
          .colorScheme
          .copyWith(
        onPrimary: Colors
            .white,
        primary: AppColors.purpleColor,
      ),
      checkboxTheme: CheckboxThemeData(
        overlayColor: MaterialStateProperty
            .all(
            AppColors.purpleColor),
        side: MaterialStateBorderSide
            .resolveWith(
                (_) =>
            const BorderSide(
                width: 2,
                color: Colors
                    .white)),
        fillColor: MaterialStateProperty
            .all(
            AppColors.purpleColor2),
        checkColor: MaterialStateProperty
            .all(
            AppColors.purpleColor),
      ),
      primaryColorDark: AppColors
          .white,
      cardColor: AppColors
          .white,
      scaffoldBackgroundColor: AppColors
          .blueSky,
      fontFamily: 'Almarai',
      primaryColor: AppColors.purpleColor,
      indicatorColor: Colors
          .transparent,

      // unselectedWidgetColor: Colors.black,
      progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: Colors
              .transparent,
          refreshBackgroundColor: Colors
              .transparent)
  );
}