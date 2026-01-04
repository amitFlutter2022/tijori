import 'dart:convert';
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
        // Parse response data if it's a string
        dynamic responseData = response.data;
        if (responseData is String) {
          try {
            responseData = jsonDecode(responseData);
          } catch (e) {
            print('⚠️ Failed to parse response string: $e');
          }
        }

        // Ensure responseData is a Map
        if (responseData is! Map<String, dynamic>) {
          print('⚠️ Response data is not a Map: ${responseData.runtimeType}');
          return ApiResponse.error(
            message: 'Invalid response format',
            statusCode: response.statusCode,
          );
        }

        // Success response
        if (fromJson != null && responseData['data'] != null) {
          final data = fromJson(responseData['data']);
          return ApiResponse.success(
            message: responseData['message'],
            data: data,
            statusCode: response.statusCode,
          );
        }

        return ApiResponse.success(
          message: responseData['message'],
          data: responseData['data'],
          statusCode: response.statusCode,
        );
      } else {
        // Parse error response data if it's a string
        dynamic responseData = response.data;
        if (responseData is String) {
          try {
            responseData = jsonDecode(responseData);
          } catch (e) {
            print('⚠️ Failed to parse error response string: $e');
          }
        }

        return ApiResponse.error(
          message: responseData is Map ? (responseData['message'] ?? 'Something went wrong') : 'Something went wrong',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print('❌ API Error: ${e.response?.statusCode}');
      print('❌ Error Message: ${e.message}');
      print('❌ Error Response: ${e.response?.data}');
      print('❌ Request Headers: ${e.requestOptions.headers}');
      print('❌ Request URL: ${e.requestOptions.baseUrl}${e.requestOptions.path}');

      final apiException = ApiException.fromDioException(e);
      return ApiResponse.error(
        message: apiException.message,
        statusCode: apiException.statusCode,
      );
    } catch (e) {
      print('❌ Unexpected Error: ${e.toString()}');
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
        // Parse response data if it's a string
        dynamic responseData = response.data;
        if (responseData is String) {
          try {
            responseData = jsonDecode(responseData);
          } catch (e) {
            print('⚠️ Failed to parse response string: $e');
          }
        }

        // Ensure responseData is a Map
        if (responseData is! Map<String, dynamic>) {
          print('⚠️ Response data is not a Map: ${responseData.runtimeType}');
          return ApiResponse.error(
            message: 'Invalid response format',
            statusCode: response.statusCode,
          );
        }

        final List<dynamic> dataList = responseData['data'] ?? [];
        final List<T> items = dataList
            .map((item) => fromJson(item as Map<String, dynamic>))
            .toList();

        return ApiResponse.success(
          message: responseData['message'],
          data: items,
          statusCode: response.statusCode,
        );
      } else {
        // Parse error response data if it's a string
        dynamic responseData = response.data;
        if (responseData is String) {
          try {
            responseData = jsonDecode(responseData);
          } catch (e) {
            print('⚠️ Failed to parse error response string: $e');
          }
        }

        return ApiResponse.error(
          message: responseData is Map ? (responseData['message'] ?? 'Something went wrong') : 'Something went wrong',
          statusCode: response.statusCode,
        );
      }
    } on DioException catch (e) {
      print('❌ API Error: ${e.response?.statusCode}');
      print('❌ Error Message: ${e.message}');
      print('❌ Error Response: ${e.response?.data}');
      print('❌ Request Headers: ${e.requestOptions.headers}');
      print('❌ Request URL: ${e.requestOptions.baseUrl}${e.requestOptions.path}');

      final apiException = ApiException.fromDioException(e);
      return ApiResponse.error(
        message: apiException.message,
        statusCode: apiException.statusCode,
      );
    } catch (e) {
      print('❌ Unexpected Error: ${e.toString()}');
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
