// services/api_service.dart
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../constant/constant.dart';

class ApiService {
  Future<dynamic> getRequest(String endpoint) async {
    final response = await http.get(
      Uri.parse('${ConstantData.baseUrl}/$endpoint'),
    );
    return _handleResponse(response);
  }

  Future<dynamic> postRequest(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    final response = await http.post(
      Uri.parse('${ConstantData.baseUrl}/$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  Future<dynamic> putRequest(String endpoint, Map<String, dynamic> data) async {
    final response = await http.put(
      Uri.parse('${ConstantData.baseUrl}/$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  Future<dynamic> deleteRequest(String endpoint) async {
    final response = await http.delete(
      Uri.parse('${ConstantData.baseUrl}/$endpoint'),
    );
    return _handleResponse(response);
  }

  Future<Map<String, dynamic>> postRequestWithStatus(
    String endpoint,
    Map<String, dynamic> data,
  ) async {
    final response = await http.post(
      Uri.parse('${ConstantData.baseUrl}/$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );
    return {
      'statusCode': response.statusCode,
      'body': _handleResponseBody(response),
    };
  }

  dynamic _handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return json.decode(response.body);
      case 400:
      case 404:
      case 500:
      default:
        throw Exception('Error: ${response.statusCode}');
    }
  }

  dynamic _handleResponseBody(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return json.decode(response.body);
      case 400:
      case 404:
      case 500:
      default:
        return null;
    }
  }
}
