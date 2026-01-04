import 'dart:io';
import 'package:dio/dio.dart';
import '../config/api_config.dart';
import '../models/api_response.dart';
import '../models/category_model.dart';
import 'base_api_service.dart';

class CategoryService extends BaseApiService {
  Future<ApiResponse<List<CategoryModel>>> getMyCategories() async {
    print('📂 CategoryService: Fetching categories from ${ApiConfig.myCategoriesEndpoint}');

    final response = await handleApiCallList<CategoryModel>(
      () => get(ApiConfig.myCategoriesEndpoint),
      fromJson: (json) => CategoryModel.fromJson(json),
    );

    print('📂 Categories fetch success: ${response.success}');
    print('📂 Categories count: ${response.data?.length ?? 0}');
    print('📂 Response message: ${response.message}');
    print('📂 Status code: ${response.statusCode}');

    return response;
  }

  Future<ApiResponse<dynamic>> createCategory({
    required String name,
    required File iconFile,
  }) async {
    print('📝 CategoryService: Creating category "$name"');

    try {
      // Create FormData
      final formData = FormData.fromMap({
        'name': name,
        'categoryIcon': await MultipartFile.fromFile(
          iconFile.path,
          filename: iconFile.path.split('/').last,
        ),
      });

      print('📝 FormData created with name: $name');
      print('📝 Icon file path: ${iconFile.path}');

      // Don't parse response as CategoryModel since the API doesn't return all required fields
      final response = await handleApiCall<Map<String, dynamic>>(
        () => upload(ApiConfig.createCategoryEndpoint, formData),
        fromJson: null,
      );

      print('📝 Category creation success: ${response.success}');
      print('📝 Response message: ${response.message}');

      return response;
    } catch (e) {
      print('❌ Error in createCategory: $e');
      return ApiResponse.error(
        message: 'Failed to create category: $e',
        statusCode: 0,
      );
    }
  }
}
