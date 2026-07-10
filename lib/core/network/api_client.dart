import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import '../error/app_exception.dart';
import 'token_storage.dart';

/// Thin wrapper around Dio. All repositories that talk to the real
/// FastAPI backend go through this instead of constructing their own
/// HTTP client, so auth headers and error mapping stay in one place.
class ApiClient {
  final Dio _dio;
  final TokenStorage tokenStorage;

  ApiClient({TokenStorage? tokenStorage})
      : tokenStorage = tokenStorage ?? TokenStorage(),
        _dio = Dio(BaseOptions(
          baseUrl: ApiConstants.baseUrl,
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
        )) {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await this.tokenStorage.read();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
    ));
  }

  Future<T> _wrap<T>(Future<Response> Function() call, T Function(dynamic data) parse) async {
    try {
      final response = await call();
      return parse(response.data);
    } on DioException catch (e) {
      throw _mapError(e);
    }
  }

  AppException _mapError(DioException e) {
    if (e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return AppException.network();
    }
    final status = e.response?.statusCode;
    final detail = e.response?.data is Map ? e.response?.data['detail'] : null;
    if (status == 401) return AppException.auth();
    if (status == 400 && detail == 'Жеткіліксіз балл') {
      return AppException.insufficientPoints();
    }
    return AppException.unknown(detail ?? e.message);
  }

  Future<T> get<T>(String path, T Function(dynamic data) parse,
      {Map<String, dynamic>? query}) {
    return _wrap(() => _dio.get(path, queryParameters: query), parse);
  }

  Future<T> post<T>(String path, T Function(dynamic data) parse,
      {Map<String, dynamic>? body}) {
    return _wrap(() => _dio.post(path, data: body), parse);
  }

  /// Raw variant — returns the decoded JSON body untouched, for callers
  /// that need to do async work (e.g. persisting a token) before mapping
  /// the response to a domain object.
  Future<dynamic> postRaw(String path, {Map<String, dynamic>? body}) async {
    try {
      final response = await _dio.post(path, data: body);
      return response.data;
    } on DioException catch (e) {
      throw _mapError(e);
    }
  }
}
