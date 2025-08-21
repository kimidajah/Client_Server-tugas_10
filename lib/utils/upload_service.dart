import 'dart:convert';
import 'package:flutter/services.dart';

class UploadService {
  static Future<Map<String, dynamic>> uploadFileLocally(String filePath) async {
    try {
      final String response = await rootBundle.loadString('assets/api/upload_result.json');
      final Map<String, dynamic> data = json.decode(response);

      if (filePath.isNotEmpty && data['success'] == true) {
        return {
          'message': data['message'],
          'filePath': filePath,
          'fileUrl': data['fileUrl'],
        };
      } else {
        throw Exception("Simulasi gagal: file tidak valid atau respons palsu.");
      }
    } catch (e) {
      throw Exception('Gagal memuat JSON lokal: $e');
    }
  }
}