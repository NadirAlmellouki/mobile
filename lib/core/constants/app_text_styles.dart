import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle get brandTitle => GoogleFonts.nunitoSans(
    fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.white,
  );
  static TextStyle get authTitleWhite => GoogleFonts.nunitoSans(
    fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.white,
  );
  static TextStyle get authTitleDark => GoogleFonts.nunitoSans(
    fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.text1,
  );
  static TextStyle get sectionTitle => GoogleFonts.nunitoSans(
    fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.text1,
  );
  static TextStyle get appBarTitle => GoogleFonts.nunitoSans(
    fontSize: 17, fontWeight: FontWeight.w600, color: AppColors.text1,
  );
  static TextStyle get cardTitle => GoogleFonts.nunitoSans(
    fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.text1,
  );
  static TextStyle get statsNumber => GoogleFonts.nunitoSans(
    fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary,
  );
  static TextStyle get bigNumber => GoogleFonts.nunitoSans(
    fontSize: 36, fontWeight: FontWeight.w900, color: AppColors.white,
  );

  static TextStyle get bodyText => GoogleFonts.inter(
    fontSize: 13, fontWeight: FontWeight.w400, color: AppColors.text2,
  );
  static TextStyle get bodySmall => GoogleFonts.inter(
    fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.text3,
  );
  static TextStyle get inputLabel => GoogleFonts.inter(
    fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.text2,
  );
  static TextStyle get inputValue => GoogleFonts.inter(
    fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.text1,
  );
  static TextStyle get buttonLabel => GoogleFonts.inter(
    fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.white,
  );
  static TextStyle get linkText => GoogleFonts.inter(
    fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.primary,
  );
  static TextStyle get chipLabel => GoogleFonts.inter(
    fontSize: 11, fontWeight: FontWeight.w600,
  );
  static TextStyle get statLabel => GoogleFonts.inter(
    fontSize: 11, fontWeight: FontWeight.w400, color: AppColors.text3,
  );
}
