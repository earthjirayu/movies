import 'dart:convert';
import 'package:http/http.dart' as http;
import 'movie.dart';

class HttpHelper {
  final String _urlBase = 'https://api.themoviedb.org/3/movie/upcoming';
  final String _urlKey = 'ecb32581446ba1d9b02d7f44864045af'; // เปลี่ยนเป็น Key ของคุณ

  Future<List<Movie>> getUpcoming() async {
    final String url = '$_urlBase?api_key=$_urlKey';
    
    // การใช้ Uri.parse คือสิ่งที่เวอร์ชันปัจจุบันบังคับใช้
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> moviesList = data['results'];
      return moviesList.map((m) => Movie.fromJson(m)).toList();
    } else {
      throw Exception('Failed to load movies');
    }
  }
}