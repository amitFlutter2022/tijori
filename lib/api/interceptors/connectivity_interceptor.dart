import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../exceptions/api_exception.dart';

class ConnectivityInterceptor extends Interceptor {
  final Connectivity _connectivity = Connectivity();

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final connectivityResult = await _connectivity.checkConnectivity();

    if (connectivityResult==(ConnectivityResult.none)) {
      return handler.reject(
        DioException(
          requestOptions: options,
          error: ApiException(
            message: 'No internet connection',
            statusCode: 0,
          ),
          type: DioExceptionType.connectionError,
        ),
      );
    }

    super.onRequest(options, handler);
  }
}
