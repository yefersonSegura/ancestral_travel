import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:google_fonts/google_fonts.dart';

class BlogContentHTML extends StatelessWidget {
  final String htmlContent;

  const BlogContentHTML({super.key, required this.htmlContent});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: size.width * 0.07,
        vertical: 30,
      ),
      child: Html(
        data: htmlContent,
        style: {
          "h2": Style(
            fontSize: FontSize(size.height * 0.035),
            fontFamily: GoogleFonts.playfairDisplay().fontFamily,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            margin: Margins.only(bottom: 12, top: 20),
          ),
          "h3": Style(
            fontSize: FontSize(size.height * 0.028),
            fontFamily: GoogleFonts.playfairDisplay().fontFamily,
            fontWeight: FontWeight.w600,
            color: Colors.orange.shade700,
            margin: Margins.only(top: 18, bottom: 8),
          ),
          "p": Style(
            fontSize: FontSize(17),
            fontFamily: GoogleFonts.lato().fontFamily,
            color: Colors.grey.shade800,
            lineHeight: const LineHeight(1.6),
            margin: Margins.only(bottom: 12),
          ),
          "ul": Style(
            padding: HtmlPaddings.only(left: 20),
            fontSize: FontSize(16),
            color: Colors.grey.shade700,
          ),
          "li": Style(
            margin: Margins.only(bottom: 6),
          ),
        },
      ),
    );
  }
}
