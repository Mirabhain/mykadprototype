import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/signature_viewmodel.dart';
import 'signature_painter.dart';

class DigitalSignatureScreen extends StatelessWidget {
  final Function(String) onLog;

  const DigitalSignatureScreen({Key? key, required this.onLog})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<SignatureViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Digital Signature'),
        backgroundColor: const Color(0xFF7c3aed),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: viewModel.clear,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.grey[100],
              child: GestureDetector(
                onPanUpdate: (details) {
                  viewModel.addPoint(details.localPosition);
                },
                onPanEnd: (details) {
                  viewModel.endStroke();
                },
                child: CustomPaint(
                  painter: SignaturePainter(viewModel.points),
                  size: Size.infinite,
                ),
              ),
            ),
          ),

          // Bottom Section
          Container(
            padding: const EdgeInsets.all(24),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Sign above',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 16),

                ElevatedButton(
                  onPressed: viewModel.hasSignature
                      ? () {
                          onLog('Digital signature created');

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('✓ Signature saved successfully!'),
                              backgroundColor: Colors.green,
                            ),
                          );

                          Navigator.pop(context);
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF7c3aed),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Save Signature'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
