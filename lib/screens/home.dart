import 'package:flutter/material.dart';
import 'package:gen_ai_app/services/mlkit_functions.dart';
import 'package:gen_ai_app/services/mlkit_service.dart';
import 'package:gen_ai_app/widgets/custom_button.dart';
import 'package:gen_ai_app/widgets/custom_container.dart';
import 'package:gen_ai_app/widgets/custom_result.dart';
import 'package:image_picker/image_picker.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final MLKitService mlkitService = MLKitService();
  String? customImage = "assets/images/default_image.png";
  String? resultText = "";
  late final MlkitFunctions mlkitFunctions;

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        customImage = image.path;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    mlkitFunctions = MlkitFunctions(mlkitService);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Color(0xFFF5F5DC),
      body: SingleChildScrollView(
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: EdgeInsets.only(top: screenHeight * 0.04),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Gen AI App",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: screenHeight * 0.15),
                CustomContainer(
                  customImage: customImage,
                  screenWidth: screenWidth,
                  screenHeight: screenHeight,
                  pickImage: _pickImage,
                ),
                SizedBox(height: screenHeight * 0.02),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomButton(
                      onClicked: () async {
                        final text = await mlkitFunctions.extractText(
                          customImage,
                        );
                        setState(() {
                          resultText = text;
                        });
                      },
                      customText: "Extract Text",
                      customWidth: screenWidth * 0.4,
                    ),
                    SizedBox(width: screenWidth * 0.01),
                    CustomButton(
                      onClicked: () async {
                        final barcodes = await mlkitFunctions.scanBarcodes(
                          customImage,
                        );
                        setState(() {
                          resultText = barcodes;
                        });
                      },
                      customText: "Extract Barcode",
                      customWidth: screenWidth * 0.4,
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.001),
                CustomButton(
                  onClicked: () async {
                    final landmarks = await mlkitFunctions.detectLandmarks(
                      customImage,
                    );
                    setState(() {
                      resultText = landmarks;
                    });
                  },
                  customText: "Extract landmark",
                  customWidth: screenWidth * 0.4,
                ),
                SizedBox(height: screenHeight * 0.02),
                Text(
                  "Result",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                CustomResult(
                  customText: resultText!,
                  customWidth1: screenWidth * 0.05,
                  customWidth2: screenWidth * 0.05,
                  customHeight: screenHeight * 0.05,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
