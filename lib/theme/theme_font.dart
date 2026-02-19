import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeFont {
  static final TextStyle appBarTitle = GoogleFonts.montserrat(
    fontWeight: FontWeight.bold,

    fontSize: 22,
  );
  static final TextStyle appBar = GoogleFonts.lato(
    fontWeight: FontWeight.bold,

    fontSize: 24,
  );
  static final TextStyle displayText = GoogleFonts.lato(fontSize: 18);
  static final TextStyle title = GoogleFonts.lato(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );
  static final TextStyle subtitle = GoogleFonts.lato(
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );
  static final TextStyle labelText = GoogleFonts.lato(
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );
  static final TextStyle buttonText = GoogleFonts.lato(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );

   static final TextStyle menuText = GoogleFonts.lato(
    fontSize: 28,
    fontWeight: FontWeight.bold,
  );
 static Widget text(
    String text, {
    TextStyle? style,
    int maxLines = 1,
    TextAlign? align,
    Color? color,
  }) {
    return Text(
      text,
      style: (style ?? ThemeFont.displayText).copyWith(color: color),
      overflow: TextOverflow.ellipsis,
      maxLines: maxLines,
      textAlign: align,
    );
  }
}
