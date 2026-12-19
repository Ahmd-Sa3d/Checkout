import 'package:dio/dio.dart';

class ApiServices {
  Dio dio = Dio();
  Future<Response> post({
    required String url,
    required String token,
    required dynamic body,
    required String? contentType,
  }) async {
    var response = await dio.post(
      url,
      data: body,
      options: Options(headers: {'Authorization': 'Bearer$token'}),
    );
    return response;
  }
}
