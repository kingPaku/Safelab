import 'package:flutter/material.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

class ScannerOcrWidget extends StatefulWidget {
  const ScannerOcrWidget({super.key});

  static String routeName = 'scanner_ocr';
  static String routePath = '/scannerOcr';

  @override
  State<ScannerOcrWidget> createState() => _ScannerOcrWidgetState();
}

class _ScannerOcrWidgetState extends State<ScannerOcrWidget> {
  String _recognized = '';
  bool _busy = false;

  Future<void> _scan() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.camera);
    if (image == null) return;
    setState(() => _busy = true);
    final input = InputImage.fromFilePath(image.path);
    final textRecognizer = TextRecognizer();
    final RecognizedText result = await textRecognizer.processImage(input);
    await textRecognizer.close();
    setState(() {
      _recognized = result.text;
      _busy = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        title: Text(
          'Scanner OCR',
          style: FlutterFlowTheme.of(context).titleLarge.override(
                font: GoogleFonts.manrope(
                  fontWeight: FlutterFlowTheme.of(context).titleLarge.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                ),
                letterSpacing: 0.0,
                fontWeight: FlutterFlowTheme.of(context).titleLarge.fontWeight,
                fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
              ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ElevatedButton.icon(
              onPressed: _busy ? null : _scan,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Scanner via appareil photo'),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  _recognized.isEmpty ? 'Aucun texte reconnu.' : _recognized,
                  style: FlutterFlowTheme.of(context).bodyMedium,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


