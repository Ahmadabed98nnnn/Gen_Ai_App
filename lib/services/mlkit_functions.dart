// services/home_actions.dart
import 'package:gen_ai_app/services/mlkit_service.dart';

class MlkitFunctions {
  final MLKitService mlkitService;

  MlkitFunctions(this.mlkitService);

  Future<String> extractText(String? imagePath) async {
    if (imagePath == null || imagePath == "assets/images/default_image.png") {
      return "Please select an image first.";
    }
    return await mlkitService.extractTextFromImage(imagePath);
  }

  Future<String> scanBarcodes(String? imagePath) async {
    if (imagePath == null) return "Please select an image first.";

    final results = await MLKitService.scanBarcodes(imagePath);
    if (results.isEmpty) return "No barcodes detected.";
    return results.join('\n\n');
  }

  Future<String> detectLandmarks(String? imagePath) async {
    if (imagePath == null) return "Please select an image first.";

    final results = await mlkitService.detectLandmarks(imagePath);
    if (results.isEmpty) return "No landmarks detected.";
    return results.join('\n');
  }
}
