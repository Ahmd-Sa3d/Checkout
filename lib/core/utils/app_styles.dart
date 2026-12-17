import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';

abstract class AppStyles {
  static TextStyle inter20Medium = GoogleFonts.inter(
    textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
  );

  static TextStyle inter18Regular = GoogleFonts.inter(
    textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w400),
  );
  static TextStyle inter24SemiBold = GoogleFonts.inter(
    textStyle: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
  );

  static TextStyle inter25Medium = GoogleFonts.inter(
    textStyle: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
  );
  static TextStyle inter22Medium = GoogleFonts.inter(
    textStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
  );

  // Inter is widely considered the closest Google Font alternative to SF Pro Text
  static TextStyle sfProText17SemiBold = GoogleFonts.inter(
    textStyle: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
  );
}
