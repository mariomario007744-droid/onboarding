import 'package:flutter/material.dart';
import 'package:test/core/utils/text_style.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  CustomButton({required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xff0D4783),
        padding: EdgeInsets.symmetric(vertical: 14, horizontal: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(text, style: Styles.fontSize14.copyWith(color: Colors.white)),
        ],
      ),
    );
  }
}
