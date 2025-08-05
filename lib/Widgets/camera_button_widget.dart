import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:gou/Services/auth_service.dart';
import 'package:path/path.dart' as path;

class CameraButton extends StatefulWidget {
  const CameraButton({super.key});

  @override
  State<CameraButton> createState() => _CameraButtonState();
}

class _CameraButtonState extends State<CameraButton> {
  String? _imageFile;
  final ImagePicker _picker = ImagePicker();
  final AuthService _authService = AuthService();

  Future<void> _takePhoto() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);

    if (photo == null) return;

    final bytes = await photo.readAsBytes();
    final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';

    final publicUrl = await _authService.uploadEvidence(
      fileName,
      bytes,
      '0952765437',
    );

    if (publicUrl != null) {
      setState(() {
        _imageFile = publicUrl;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Subido correctamente.')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error subiendo evidencia.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand, // 🔥 Para que los hijos ocupen todo el espacio
      children: [
        if (_imageFile != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              _imageFile!,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return const Center(child: CircularProgressIndicator());
              },
              errorBuilder: (context, error, stackTrace) =>
                  const Center(child: Icon(Icons.error)),
            ),
          )
        else
          Center(
            child: IconButton(
              icon:
                  const Icon(Icons.camera_alt, size: 32, color: Colors.black87),
              onPressed: _takePhoto,
              tooltip: 'Tomar foto',
            ),
          ),
      ],
    );
  }
}

