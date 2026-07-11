import 'package:flutter/material.dart';
import 'package:test/core/utils/text_style.dart';

class SubtitleView extends StatelessWidget {
  final String text;
  const SubtitleView({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Styles.fontSize14.copyWith(
        color: Colors.grey,
        fontWeight: FontWeight.w400,
      ),
      textAlign: TextAlign.center,
    );
  }
}
