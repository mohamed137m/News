import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news/core/data/remote/api_config.dart';

abstract class BaseApiServices {
  Future<dynamic> get(String endPoint, {Map<String, dynamic>? prams});
}

class ApiService extends BaseApiServices {
  static ApiService instance = ApiService._();

  factory ApiService() => instance;
  ApiService._();
  @override
  Future<dynamic> get(String endPoint, {Map<String, dynamic>? prams}) async {
    var url = Uri.https(ApiConfig.baseUrl, 'v2/$endPoint', {
      'apiKey': ApiConfig.apiKey,
      ...?prams,
    });
    try {
      final http.Response response = await http.get(url);
      return jsonDecode(response.body) as Map<String, dynamic>;
    } catch (e) {
      return Exception('No Found Data');
    }
  }
}
