import 'package:flutter/material.dart';
import 'package:memory_cards/utils/colors.dart';

class HighlightedText extends StatelessWidget {
  final String text;
  final String searchQuery;
  final TextStyle? textStyle;
  final bool wrap;

  const HighlightedText({
    super.key,
    required this.text,
    required this.searchQuery,
    required this.textStyle,
    required this.wrap,
  });

  TextSpan _buildHighlightedSpan(String text, TextStyle? baseStyle) {
    if (searchQuery.isEmpty ||
        !text.toLowerCase().contains(searchQuery.toLowerCase())) {
      return TextSpan(text: text, style: baseStyle);
    }

    final List<TextSpan> spans = [];
    final String lowerText = text.toLowerCase();
    final String lowerQuery = searchQuery.toLowerCase();
    int start = 0;
    int indexOfMatch;

    while ((indexOfMatch = lowerText.indexOf(lowerQuery, start)) != -1) {
      if (indexOfMatch > start) {
        spans.add(TextSpan(text: text.substring(start, indexOfMatch)));
      }

      spans.add(
        TextSpan(
          text: text.substring(
            indexOfMatch,
            indexOfMatch + searchQuery.length,
          ),
          style: TextStyle(
            backgroundColor: AppTheme.darkColorScheme.primary,
            color: Colors.black,
          ),
        ),
      );

      start = indexOfMatch + searchQuery.length;
    }

    if (start < text.length) {
      spans.add(TextSpan(text: text.substring(start)));
    }

    return TextSpan(children: spans, style: baseStyle);
  }

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: _buildHighlightedSpan(
        text,
        textStyle
        ),
      maxLines: wrap ? null : 2,
      );
  }
}
