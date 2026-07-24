import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class CloudinaryService {
  final Uri backendUploadUrl;

  CloudinaryService({required String backendBaseUrl})
      : backendUploadUrl = Uri.parse('$backendBaseUrl/upload');

  /// Upload a local image file to the backend Cloudinary endpoint.
  /// Returns the secure image URL.
  Future<String> uploadImage(File imageFile) async {
    final request = http.MultipartRequest('POST', backendUploadUrl);
    request.files.add(await http.MultipartFile.fromPath('file', imageFile.path));

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode != 200) {
      throw Exception('Upload failed: ${response.statusCode} ${response.reasonPhrase}');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final url = body['secure_url'] as String? ?? body['url'] as String?;

    if (url == null) {
      throw Exception('Missing URL in Cloudinary response: ${response.body}');
    }

    return url;
  }
}
