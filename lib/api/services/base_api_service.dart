import 'package:dio/dio.dart';
import '../dio_client.dart';
import '../exceptions/api_exception.dart';
import '../models/api_response.dart';

abstract class BaseApiService {
  final DioClient _dioClient = DioClient.instance;

  Dio get dio => _dioClient.dio;

  Future<ApiResponse<T>> handleApiCall<T>(
    Future<Response> Function() apiCall, {
    T Function(dynamic)? fromJson,
  }) async {
    try {
      final response = await apiCall();

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        // Success response
        if (fromJson != null && response.data['data'] != null) {
          final data = fromJson(response.data['data']);
          return ApiResponse.success(
            message: response.data['message'],
            data: data,
            statusCode: response.statusCode,
          );
        }

        return ApiResponse.success(
          message: response.data['message'],
          data: response.data['data'],
          statusCode: response.statusCode,
        );
      } else {
        return ApiResponse.error(
          message: response.data['message'] ?? 'Something went wrong',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      final apiException = ApiException.fromDioException(e);
      return ApiResponse.error(
        message: apiException.message,
        statusCode: apiException.statusCode,
      );
    } catch (e) {
      return ApiResponse.error(
        message: 'Unexpected error: ${e.toString()}',
        statusCode: 0,
      );
    }
  }

  Future<ApiResponse<List<T>>> handleApiCallList<T>(
    Future<Response> Function() apiCall, {
    required T Function(Map<String, dynamic>) fromJson,
  }) async {
    try {
      final response = await apiCall();

      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        final List<dynamic> dataList = response.data['data'] ?? [];
        final List<T> items = dataList
            .map((item) => fromJson(item as Map<String, dynamic>))
            .toList();

        return ApiResponse.success(
          message: response.data['message'],
          data: items,
          statusCode: response.statusCode,
        );
      } else {
        return ApiResponse.error(
          message: response.data['message'] ?? 'Something went wrong',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      final apiException = ApiException.fromDioException(e);
      return ApiResponse.error(
        message: apiException.message,
        statusCode: apiException.statusCode,
      );
    } catch (e) {
      return ApiResponse.error(
        message: 'Unexpected error: ${e.toString()}',
        statusCode: 0,
      );
    }
  }

  Future<Response> get(String path,
      {Map<String, dynamic>? queryParameters}) async {
    return await _dioClient.get(path, queryParameters: queryParameters);
  }

  Future<Response> post(String path, {dynamic data}) async {
    return await _dioClient.post(path, data: data);
  }

  Future<Response> put(String path, {dynamic data}) async {
    return await _dioClient.put(path, data: data);
  }

  Future<Response> patch(String path, {dynamic data}) async {
    return await _dioClient.patch(path, data: data);
  }

  Future<Response> delete(String path, {dynamic data}) async {
    return await _dioClient.delete(path, data: data);
  }

  Future<Response> upload(
    String path,
    FormData formData, {
    ProgressCallback? onSendProgress,
  }) async {
    return await _dioClient.upload(
      path,
      formData,
      onSendProgress: onSendProgress,
    );
  }

  Future<Response> download(
    String urlPath,
    String savePath, {
    ProgressCallback? onReceiveProgress,
  }) async {
    return await _dioClient.download(
      urlPath,
      savePath,
      onReceiveProgress: onReceiveProgress,
    );
  }
}
