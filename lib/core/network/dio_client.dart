import 'package:dio/dio.dart';

import 'api_endpoints.dart';

Dio createClient() => Dio(
  BaseOptions(
    baseUrl: ApiEndpoints.base,
    connectTimeout: const Duration(seconds: 10),
    sendTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 15),
    contentType: Headers.jsonContentType,
    headers: {'Accept': 'application/json'},
  ),
);
