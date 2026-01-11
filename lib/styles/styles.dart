import 'package:flutter/cupertino.dart';

import 'colors.dart';

class Styles{
  static const BoxDecoration boxStyleWhite=BoxDecoration(
    color: AppColors.themeColorWhite,
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(30),
      topRight: Radius.circular(30)
    )
  );

  static const BoxDecoration newsCardStyle=BoxDecoration(
    color: AppColors.themeColorWhite,
    borderRadius: BorderRadius.only(
      topRight: Radius.circular(20),
      topLeft: Radius.circular(20),
      bottomLeft: Radius.circular(20)
    )
  );


  static const TextStyle textBoldBlack=TextStyle(
    color: AppColors.themeColorBlack,
    fontSize: 23,
    fontWeight: FontWeight.bold
  );

  static const TextStyle textBoldBlackMid=TextStyle(
    color: AppColors.themeColorBlack,
    fontSize: 16,
    fontWeight: FontWeight.bold
  );

  static const TextStyle textBoldGreySmall=TextStyle(
    color: AppColors.themecolorGrey,
    fontSize: 13,
    fontWeight: FontWeight.bold
  );

  static const TextStyle textBoldBigBlack=TextStyle(
    color: AppColors.themeColorBlack,
    fontSize: 30,
    fontWeight: FontWeight.bold
  );


  static const TextStyle textBoldMedWhite=TextStyle(
    color: AppColors.themeColorWhite,
    fontSize: 20,
    fontWeight: FontWeight.bold
  );

  static const TextStyle textBoldBigWhite=TextStyle(
    color: AppColors.themeColorWhite,
    fontSize: 24,
    fontWeight: FontWeight.bold
  );


  static const TextStyle textBoldSmallWhite=TextStyle(
    color: AppColors.themeColorWhite,
    fontSize: 18,
    fontWeight: FontWeight.bold
  );

  static const TextStyle txtBlueBold=TextStyle(
    color: AppColors.themeColorBlue,
    fontWeight: FontWeight.bold,
    fontSize: 30
  );


}