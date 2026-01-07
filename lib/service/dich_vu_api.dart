import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/tin_tuc.dart';

class DichVuApi {
  static const String duongDanTinTuc = 'https://saurav.tech/NewsAPI/top-headlines/category/technology/us.json';

  static Future<List<TinTuc>> layTinTucCongNghe() async {
    try {
      final phanHoi = await http.get(Uri.parse(duongDanTinTuc));
      if (phanHoi.statusCode == 200) {
        List duLieu = jsonDecode(phanHoi.body)['articles'];
        return duLieu.map((item) => TinTuc.tuJson(item)).toList();
      }
    } catch (e) {
      print("Lỗi tải tin tức: $e");
    }
    return [];
  }
}