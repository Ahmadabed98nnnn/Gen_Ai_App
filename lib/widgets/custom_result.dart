import 'package:flutter/material.dart';

class CustomResult extends StatelessWidget {
  const CustomResult({
    super.key,
    required this.customText,
    required this.customWidth1,
    required this.customWidth2,
    required this.customHeight,
  });
  final String customText;
  final double customWidth1;
  final double customWidth2;
  final double customHeight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: customWidth1,
        right: customWidth2,
        bottom: customHeight,
      ),
      child: Align(
        alignment: AlignmentGeometry.centerLeft,
        child: Text(customText, style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
