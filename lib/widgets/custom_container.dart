import 'dart:io';

import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key,
    required this.customImage,
    required this.screenWidth,
    required this.screenHeight,
    required VoidCallback pickImage,
  }) : _pickImage = pickImage;
  final String? customImage;
  final double screenWidth;
  final double screenHeight;
  final VoidCallback _pickImage;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _pickImage,
      child: Container(
        width: screenWidth * 0.81,
        height: screenHeight * 0.35,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        child: customImage != null && customImage!.startsWith('/')
            ? Image.file(File(customImage!), fit: BoxFit.cover)
            : Image.asset(customImage!),
      ),
    );
  }
}
