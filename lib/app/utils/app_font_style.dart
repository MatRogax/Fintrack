import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum AppTextStyle {
  titleLarge,
  titleMedium,
  paragraphLarge,
  paragraphMedium,
  label,
}

class AppText extends StatelessWidget {
  final String text;
  final AppTextStyle type;
  final Color? color;
  final TextAlign? align;
  final FontWeight? fontWeight;
  final int? maxLines;
  final TextOverflow? overflow;

  const AppText(
    this.text, {
    super.key,
    this.type = AppTextStyle.paragraphMedium,
    this.color,
    this.align,
    this.fontWeight,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    final TextStyle baseStyle = _getBaseStyle(type, context);

    final TextStyle finalStyle = baseStyle.copyWith(
      color: color,
      fontWeight: fontWeight,
    );

    return Text(
      text,
      style: finalStyle,
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  TextStyle _getBaseStyle(AppTextStyle type, BuildContext context) {
    final Color defaultColor = Theme.of(
      context,
    ).colorScheme.onBackground;
    final Color secondaryColor = Theme.of(
      context,
    ).colorScheme.onSurfaceVariant;

    switch (type) {
      case AppTextStyle.titleLarge:
        return GoogleFonts.poppins(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: defaultColor,
        );
      case AppTextStyle.titleMedium:
        return GoogleFonts.poppins(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: defaultColor,
        );
      case AppTextStyle.paragraphLarge:
        return GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: secondaryColor,
        );
      case AppTextStyle.paragraphMedium:
        return GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: secondaryColor,
        );
      case AppTextStyle.label:
        return GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: defaultColor,
        );
    }
  }
}
