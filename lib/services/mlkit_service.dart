import 'dart:io';
import 'package:google_mlkit_barcode_scanning/google_mlkit_barcode_scanning.dart';
import 'package:google_mlkit_image_labeling/google_mlkit_image_labeling.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class MLKitService {
  final TextRecognizer _textRecognizer = TextRecognizer();

  Future<String> extractTextFromImage(String imagePath) async {
    try {
      final inputImage = InputImage.fromFile(File(imagePath));
      final RecognizedText recognizedText = await _textRecognizer.processImage(
        inputImage,
      );

      if (recognizedText.text.isEmpty) {
        return "No text found in image.";
      }

      return recognizedText.text;
    } catch (e) {
      print("❌ ML Kit text recognition error: $e");
      return "Error extracting text: $e";
    }
  }

  Future<List<String>> detectLandmarks(String imagePath) async {
    try {
      final inputImage = InputImage.fromFile(File(imagePath));
      final ImageLabeler labeler = ImageLabeler(
        options: ImageLabelerOptions(confidenceThreshold: 0.6),
      );

      final List<ImageLabel> labels = await labeler.processImage(inputImage);
      await labeler.close();

      if (labels.isEmpty) return ['No landmarks or objects detected.'];

      return labels
          .map(
            (label) =>
                '${label.label} (${(label.confidence * 100).toStringAsFixed(2)}%)',
          )
          .take(5)
          .toList();
    } catch (e) {
      print('❌ ML Kit landmark detection error: $e');
      return ['Error detecting landmarks: $e'];
    }
  }

  void dispose() {
    _textRecognizer.close();
  }

  static Future<List<String>> scanBarcodes(String imagePath) async {
    try {
      final InputImage inputImage = InputImage.fromFilePath(imagePath);
      final BarcodeScanner barcodeScanner = BarcodeScanner();

      final List<Barcode> barcodes = await barcodeScanner.processImage(
        inputImage,
      );
      await barcodeScanner.close();

      if (barcodes.isEmpty) return ['No barcodes detected.'];

      return barcodes.map((barcode) {
        String type = barcode.type.toString();
        String value = barcode.displayValue ?? 'Unknown';
        return 'Type: $type\nValue: $value';
      }).toList();
    } catch (e) {
      print('❌ ML Kit barcode scanning error: $e');
      return ['Error scanning barcodes'];
    }
  }
}
