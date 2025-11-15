import 'dart:convert';
import 'package:http/http.dart' as http;

class ImageService {
  static const _baseUrl = 'https://november7-730026606190.europe-west1.run.app';

  static Future<String> fetchRandomImage() async {
    final response = await http.get(Uri.parse('$_baseUrl/image'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['url'] as String;
    } else {
      throw Exception('Failed to load image');
    }
  }
}
