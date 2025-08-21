import 'dart:io';
import 'package:flutter/material.dart';
import '../utils/file_picker_helper.dart';
import '../utils/upload_service.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  String? _pickedFilePath;
  String? _responseMessage;
  String? _fileUrl;

  Future<void> handlePickAndUpload() async {
    final pickedPath = await FilePickerHelper.pickFile();

    if (pickedPath != null) {
      setState(() {
        _pickedFilePath = pickedPath;
        _responseMessage = null;
        _fileUrl = null;
      });

      try {
        final result = await UploadService.uploadFileLocally(pickedPath);
        setState(() {
          _responseMessage = result['message'];
          _fileUrl = result['fileUrl'];
        });
      } catch (e) {
        setState(() {
          _responseMessage = 'Terjadi kesalahan saat upload: $e';
        });
      }
    } else {
      setState(() {
        _responseMessage = 'Tidak ada file yang dipilih.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Simulasi Upload Lokal")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: handlePickAndUpload,
              child: const Text("Pilih File"),
            ),
            const SizedBox(height: 20),
            
            if (_pickedFilePath != null &&
                (_pickedFilePath!.endsWith('.jpg') || _pickedFilePath!.endsWith('.png')))
              Image.file(File(_pickedFilePath!), height: 200),

            const SizedBox(height: 10),
            if (_pickedFilePath != null)
              Text("File dipilih: $_pickedFilePath", style: const TextStyle(fontSize: 14)),

            const SizedBox(height: 20),
            if (_responseMessage != null)
              Text("Respon: $_responseMessage", style: const TextStyle(fontWeight: FontWeight.bold)),
            if (_fileUrl != null)
              Text("Simulasi URL File: $_fileUrl", style: const TextStyle(color: Colors.blue)),
          ],
        ),
      ),
    );
  }
}