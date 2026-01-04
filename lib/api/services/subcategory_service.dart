import '../config/api_config.dart';
import '../models/api_response.dart';
import '../models/subcategory_model.dart';
import 'base_api_service.dart';

class SubcategoryService extends BaseApiService {
  Future<ApiResponse<List<SubcategoryModel>>> getSubcategoriesByCategory(String categoryId) async {
    print('📂 SubcategoryService: Fetching subcategories for category $categoryId');

    final response = await handleApiCallList<SubcategoryModel>(
      () => get(ApiConfig.subcategoriesByCategoryEndpoint(categoryId)),
      fromJson: (json) => SubcategoryModel.fromJson(json),
    );

    print('📂 Subcategories fetch success: ${response.success}');
    print('📂 Subcategories count: ${response.data?.length ?? 0}');
    print('📂 Response message: ${response.message}');
    print('📂 Status code: ${response.statusCode}');

    return response;
  }
}
