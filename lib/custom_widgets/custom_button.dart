import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String image;
  final String text;
  final Color color;
  final Color textColor;
  final VoidCallback onPressed;
  final EdgeInsets? padding;

  const CustomButton({
    super.key,
    required this.text,
    required this.image,
    required this.color,
    required this.textColor,
    required this.onPressed,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 48,
      margin: padding ?? EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 1,
          backgroundColor: color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: onPressed,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            image.isNotEmpty ? Image.asset(image, height: 20, width: 20) : Container(),
            image.isNotEmpty ? SizedBox(width: 10) : Container(),
            Text(
              text,
              style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
