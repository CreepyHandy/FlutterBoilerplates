import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import '../utils/logger.dart';

/// A wrapper class for configuring and accessing the [Dio] HTTP client.
class DioClient {
  late final Dio dio;

  DioClient() {
    final baseUrl = dotenv.env['API_BASE_URL'] ?? 'https://api.example.com';
    
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 15),
        responseType: ResponseType.json,
      ),
    );

    // Only add logging interceptors during debug/profile runs
    if (!kReleaseMode) {
      dio.interceptors.add(
        TalkerDioLogger(
          settings: const TalkerDioLoggerSettings(
            printRequestHeaders: true,
            printResponseHeaders: false,
            printRequestData: true,
            printResponseData: true,
            printResponseMessage: true,
          ),
        ),
      );
      AppLogger.debug('Talker HTTP Interceptor registered on BaseUrl: $baseUrl');
    }
  }
}
