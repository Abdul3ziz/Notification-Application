import 'dart:io';
import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../config/app_config.dart';
import '../utils/exceptions.dart';
import 'storage_service.dart';

class ApiService {
  static final ApiService instance = ApiService._internal();
  factory ApiService() => instance;
  ApiService._internal();

  late Dio _dio;
  final StorageService _storage = StorageService.instance;

  void initialize() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.apiBaseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Add interceptors
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: _onRequest,
      onError: _onError,
    ));
  }

  Future<void> _onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Add auth token
    final token = await _storage.getAuthToken();
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    // Check connectivity
    final connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult == ConnectivityResult.none) {
      return handler.reject(
        DioException(
          requestOptions: options,
          error: NoInternetException(),
        ),
      );
    }

    handler.next(options);
  }

  Future<void> _onError(
    DioException error,
    ErrorInterceptorHandler handler,
  ) async {
    if (error.response?.statusCode == 401) {
      // Token expired, attempt refresh
      try {
        await _refreshToken();
        // Retry the request
        final response = await _dio.fetch(error.requestOptions);
        return handler.resolve(response);
      } catch (e) {
        // Refresh failed, logout user
        await _storage.clearAuthToken();
        return handler.reject(error);
      }
    }

    handler.next(error);
  }

  Future<void> _refreshToken() async {
    // Implement token refresh logic
    // This will be called when the backend is ready
  }

  // Generic request method with retry logic
  Future<Response> _request(
    String method,
    String path, {
    Map<String, dynamic>? queryParameters,
    dynamic data,
    Options? options,
    int retryCount = 0,
  }) async {
    try {
      Response response;
      switch (method.toUpperCase()) {
        case 'GET':
          response = await _dio.get(
            path,
            queryParameters: queryParameters,
            options: options,
          );
          break;
        case 'POST':
          response = await _dio.post(
            path,
            data: data,
            queryParameters: queryParameters,
            options: options,
          );
          break;
        case 'PUT':
          response = await _dio.put(
            path,
            data: data,
            queryParameters: queryParameters,
            options: options,
          );
          break;
        case 'DELETE':
          response = await _dio.delete(
            path,
            data: data,
            queryParameters: queryParameters,
            options: options,
          );
          break;
        default:
          throw Exception('Unsupported HTTP method: $method');
      }
      return response;
    } on DioException catch (e) {
      if (_shouldRetry(e) && retryCount < AppConfig.maxRetries) {
        await Future.delayed(AppConfig.retryDelay * (retryCount + 1));
        return _request(
          method,
          path,
          queryParameters: queryParameters,
          data: data,
          options: options,
          retryCount: retryCount + 1,
        );
      }
      throw _handleError(e);
    }
  }

  bool _shouldRetry(DioException error) {
    return error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        (error.response?.statusCode ?? 0) >= 500;
  }

  Exception _handleError(DioException error) {
    if (error.error is NoInternetException) {
      return error.error as NoInternetException;
    }

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return TimeoutException('Request timeout');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode ?? 0;
        final message = error.response?.data['message'] ?? 'Unknown error';
        return ApiException(statusCode, message);
      default:
        return NetworkException('Network error occurred');
    }
  }

  // API Methods

  // Authentication
  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await _request('POST', '/auth/login', data: {
      'email': email,
      'password': password,
    });
    return response.data;
  }

  Future<Map<String, dynamic>> register(
    String email,
    String password,
    String displayName,
  ) async {
    final response = await _request('POST', '/auth/register', data: {
      'email': email,
      'password': password,
      'displayName': displayName,
    });
    return response.data;
  }

  Future<Map<String, dynamic>> socialLogin(String provider, String token) async {
    final response = await _request('POST', '/auth/social', data: {
      'provider': provider,
      'token': token,
    });
    return response.data;
  }

  // User
  Future<Map<String, dynamic>> getUserProfile() async {
    final response = await _request('GET', '/user/profile');
    return response.data;
  }

  Future<void> updateFCMToken(String token) async {
    await _request('PUT', '/user/fcm-token', data: {'fcmToken': token});
  }

  Future<void> updateUserProfile(Map<String, dynamic> data) async {
    await _request('PUT', '/user/profile', data: data);
  }

  // Reminders
  Future<List<dynamic>> getReminders({
    int page = 1,
    int limit = 20,
    String? categoryId,
  }) async {
    final response = await _request('GET', '/reminders', queryParameters: {
      'page': page,
      'limit': limit,
      if (categoryId != null) 'categoryId': categoryId,
    });
    return response.data['reminders'];
  }

  Future<Map<String, dynamic>> createReminder(Map<String, dynamic> data) async {
    final response = await _request('POST', '/reminders', data: data);
    return response.data;
  }

  Future<Map<String, dynamic>> updateReminder(
    String id,
    Map<String, dynamic> data,
  ) async {
    final response = await _request('PUT', '/reminders/$id', data: data);
    return response.data;
  }

  Future<void> deleteReminder(String id) async {
    await _request('DELETE', '/reminders/$id');
  }

  // Categories
  Future<List<dynamic>> getCategories() async {
    final response = await _request('GET', '/categories');
    return response.data['categories'];
  }

  Future<Map<String, dynamic>> createCategory(Map<String, dynamic> data) async {
    final response = await _request('POST', '/categories', data: data);
    return response.data;
  }

  // Broadcasts
  Future<List<dynamic>> getBroadcasts({int page = 1, int limit = 20}) async {
    final response = await _request('GET', '/broadcasts', queryParameters: {
      'page': page,
      'limit': limit,
    });
    return response.data['broadcasts'];
  }

  Future<void> markBroadcastAsRead(String id) async {
    await _request('PUT', '/broadcasts/$id/read');
  }

  // File upload
  Future<String> uploadFile(File file) async {
    final fileName = file.path.split('/').last;
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(file.path, filename: fileName),
    });

    final response = await _request(
      'POST',
      '/upload',
      data: formData,
      options: Options(
        headers: {'Content-Type': 'multipart/form-data'},
      ),
    );

    return response.data['url'];
  }
}
