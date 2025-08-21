class UploadResult {
  final bool success;
  final String message;
  final String fileUrl;

  UploadResult({
    required this.success,
    required this.message,
    required this.fileUrl,
  });

  factory UploadResult.fromJson(Map<String, dynamic> json) {
    return UploadResult(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      fileUrl: json['fileUrl'] ?? '',
    );
  }
}