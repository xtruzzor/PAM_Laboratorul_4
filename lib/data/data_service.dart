// data_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class DataService {
  static const String feedUrl = 'https://test-api-jlbn.onrender.com/v1/feed';
  static const String feedDetailUrl = 'https://test-api-jlbn.onrender.com/v1/feed/details';

  Future<Map<String, dynamic>?> fetchFeedData() async {
    final response = await http.get(Uri.parse(feedUrl));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    }
    return null;
  }

  Future<Map<String, dynamic>?> fetchFeedDetailData() async {
    final response = await http.get(Uri.parse(feedDetailUrl));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    }
    return null;
  }
}
