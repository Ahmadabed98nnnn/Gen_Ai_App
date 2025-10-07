import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.customText,
    required this.customWidth,
    required this.onClicked,
  });
  final String customText;
  final double customWidth;
  final VoidCallback? onClicked;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: customWidth,
      child: ElevatedButton(
        onPressed: onClicked,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          customText,
          style: TextStyle(fontSize: 12, color: Colors.white),
        ),
      ),
    );
  }
}
