// import 'dart:convert';

// import 'package:http/http.dart' as http;

// class ApiClient {
//   String appBaseUrl = '';
//   static String noInternetMessage = 'connection_to_api_server_failed';
//   final int timeoutInSeconds = 30;

//   late Map<String, String> _mainHeaders;

//   Future<http.Response> getData(
//     String uri, {
//     Map<String, dynamic>? query,
//     Map<String, String>? headers,
//   }) async {
//     try {
//       http.Response response = await http.get(
//         Uri.parse(appBaseUrl + uri),
//         headers: headers ?? _mainHeaders,
//       );
//       return response;
//     } catch (e) {
//       return http.Response('', 1);
//     }
//   }

//   Future<http.Response> postData(
//     String uri,
//     dynamic body, {
//     Map<String, String>? headers,
//   }) async {
//     try {
//       http.Response response = await http.post(
//         Uri.parse(appBaseUrl + uri),
//         body: jsonEncode(body),
//         headers: headers ?? _mainHeaders,
//       );
//       return response;
//     } catch (e) {
//       return http.Response('', 1);
//     }
//   }

//   Future<http.Response> putData(
//     String uri,
//     dynamic body, {
//     Map<String, String>? headers,
//   }) async {
//     try {
//       http.Response response = await http.put(
//         Uri.parse(appBaseUrl + uri),
//         body: jsonEncode(body),
//         headers: headers ?? _mainHeaders,
//       );
//       return response;
//     } catch (e) {
//       return http.Response('', 1);
//     }
//   }

//   Future<http.Response> deleteData(
//     String uri, {
//     Map<String, String>? headers,
//   }) async {
//     try {
//       http.Response response = await http.delete(
//         Uri.parse(appBaseUrl + uri),
//         headers: headers ?? _mainHeaders,
//       );
//       return response;
//     } catch (e) {
//       return http.Response('', 1);
//     }
//   }
// }

