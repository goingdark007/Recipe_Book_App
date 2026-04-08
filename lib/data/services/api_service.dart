import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

import '../../core/app_strings.dart';

part 'api_response.dart';

class ApiService {

  static final Logger logger = Logger();

  //final String? Function() token;

  //const ApiService({required this.token});

  static Future<APIResponse> getRequest({required String url}) async {

    try{

      final Uri uri = Uri.parse(url);

      _logRequest(url, null);

      final headers = {
        "Accept": 'application/json',
        "Content-Type": 'application/json',
        "x-api-key" : AppStrings.apiKey,
        // "Token" : token() ?? ''
      };

      final response = await http.get(uri, headers: headers);

      _logResponse(url, response);

      final int statusCode = response.statusCode;

      if (statusCode == 200 || statusCode == 201){
        final decodedData = jsonDecode(response.body);
        return APIResponse(responseCode: statusCode, body: decodedData, isSuccess: true);

      } else {
        final decodedData = jsonDecode(response.body);
        return APIResponse(responseCode: statusCode, body: decodedData, isSuccess: false);
      }

    } catch (e) {
      return APIResponse(responseCode: 000, isSuccess: false, errorMessage: e.toString());
    }

  }

  static Future<APIResponse> postRequest ({required String url, required Map<String, dynamic>? body}) async {
    try {
      Uri uri = Uri.parse(url);
      _logRequest(url, null);
      final headers = {
        "Accept": 'application/json',
        "Content-Type": 'application/json',
        "x-api-key" : AppStrings.apiKey,
        // "Token" : token() ?? ''
      };
      final http.Response response = await http.post(
          uri,
          headers: headers,
          body: body != null ? jsonEncode(body) : null
      );
      _logRequest(url, null);
      final int statusCode = response.statusCode;
      if (statusCode == 200 || statusCode == 201) {
        final decodedData = jsonDecode(response.body);
        return APIResponse(
            body: decodedData, responseCode: statusCode, isSuccess: true
        );
      } else {
        final decodedData = jsonDecode(response.body);
        return APIResponse(
            body: decodedData, responseCode: statusCode, isSuccess: false
        );
      }
    } catch (e) {
      return APIResponse(responseCode: 000, body: null, isSuccess: false, errorMessage: e.toString());
    }

  }


  static void _logRequest(String url, Map<String, dynamic>? body){
    logger.i('''
    Request URL1 => $url
    Request Body => $body
    ''');
  }

  static void _logResponse(String url, http.Response response){
    logger.i('''
      Response URL => $url
      Response Code => ${response.statusCode}
      Response Body => ${response.body}
     ''');
  }

}