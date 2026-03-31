import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiClient {
  final String baseurl = 'https://dummyjson.com';

  Future<http.Response> get({
    required String endpoint,
    Map<String, String>? headers,
  }) async {
    try {
      http.Response response = await http.get(
        Uri.parse(baseurl + endpoint),
        headers: headers,
      );
      return response;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return http.Response('', 1);
    }
  }

  Future<http.Response> post({
    required dynamic endpoint,
    required body,
    Map<String, String>? header,
  }) async {
    try {
      print(jsonEncode(body));

      http.Response response = await http.post(
        Uri.parse(baseurl + endpoint),
        body: body,
      );
      print(response.statusCode);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return http.Response('', 1);
    }
  }

  Future<http.Response> put({
    required dynamic endpoint,
    required body,
    Map<String, String>? header,
  }) async {
    try {
      print(jsonEncode(body));

      http.Response response = await http.put(
        Uri.parse(baseurl + endpoint),
        body: body,
      );
      print(response.statusCode);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return http.Response('', 1);
    }
  }

  Future<http.Response> delete({
    required dynamic endpoint,
    Map<String, String>? header,
  }) async {
    try {
      http.Response response = await http.delete(Uri.parse(baseurl + endpoint));
      print(response.statusCode);
      return response;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return http.Response('', 1);
    }
  }

  //   Future<http.Response> getData(
  //   String uri, {
  //   Map<String, dynamic>? query,
  //   Map<String, String>? headers,
  // }) async {
  //   try {
  //     http.Response response = await http.get(
  //       Uri.parse(baseurl + uri),
  //       headers: headers,
  //     );
  //     return response;
  //   } catch (e) {
  //     return http.Response('', 1);
  //   }
  // }
}
