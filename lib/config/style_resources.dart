import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import 'color.dart';



class StyleResources {
  static TextStyle mainHeadStyle(BuildContext context) {
    double size = 25.0;
    return GoogleFonts.poppins(
      color: AppColor.primary,
      fontSize: size,
      fontWeight: FontWeight.w500,
    );
  }

  static TextStyle createStyle(BuildContext context) {
    double size = 18.0;
    return GoogleFonts.poppins(
      decoration: TextDecoration.underline,
      decorationColor: AppColor.primary,
      decorationStyle: TextDecorationStyle.solid,
      decorationThickness: 2.0,
      color: AppColor.primary,
      fontSize: size,
      fontWeight: FontWeight.w700,
    );
  }

  static TextStyle buttonText(BuildContext context) {
    double size = 16.0;
    return GoogleFonts.poppins(
      color:AppColor.grey1,
      fontSize: size,
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle labelText() {
    return GoogleFonts.poppins(
      color: AppColor.textBorderColor,
      fontSize: 12,
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle hintText() {
    return GoogleFonts.poppins(
      color: AppColor.textBorderColor,
      fontSize: 12,
      fontWeight: FontWeight.w400,
    );
  }
  static TextStyle underLineText(BuildContext context) {
    return GoogleFonts.poppins(
      color: AppColor.primary,
      decoration: TextDecoration.underline,
      fontSize: 15,
      fontWeight: FontWeight.w500,
    );
  }


}
