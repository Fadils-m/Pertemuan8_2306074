import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/photo_model.dart';

class PhotoService {
  static Future<List<PhotoModel>> getPhotos() async {
    // API picsum.photos untuk gambar random
    final response = await http.get(
      Uri.parse('https://picsum.photos/v2/list?page=2&limit=100'),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((e) => PhotoModel.fromJson(e as Map<String, dynamic>)).toList();
    } else {
      throw Exception('Gagal mengambil data foto');
    }
  }
}