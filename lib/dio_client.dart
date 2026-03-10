import 'package:dio/dio.dart';

import 'package:firebase_auth/firebase_auth.dart';

class DioClient {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl:
          "https://todo-list-app-bc441-default-rtdb.asia-southeast1.firebasedatabase.app/",
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 3),
    ),
  );

  // This is a static getter that returns the dio instance with interceptors
  static Dio get instance {
    _addInterceptors();
    return _dio;
  }

  static void _addInterceptors() {
    // We check if the interceptor is already added to avoid duplicates
    if (_dio.interceptors.any((i) => i is InterceptorsWrapper)) return;

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final user = FirebaseAuth.instance.currentUser;
          if (user != null) {
            // Fetch the latest token from Firebase
            final token = await user.getIdToken();

            // Attach it as the 'auth' parameter required by Firebase REST API
            options.queryParameters['auth'] = token;
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) {
          // You can also handle global errors here (like 401 Unauthorized)
          return handler.next(e);
        },
      ),
    );
  }
}
