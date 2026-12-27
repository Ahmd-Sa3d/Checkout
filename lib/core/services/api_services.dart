import 'package:dio/dio.dart';

class ApiServices {
  Dio dio = Dio();
  Future<Response> post({
    required String url,
    required String token,
    required dynamic body,
     Map<String,String>? header,
     String? contentType,
  }) async {
    var response = await dio.post(
      url,
      data: body,
      options: Options(
        contentType: contentType,
        headers: header ??{'Authorization': 'Bearer $token'},
      ),
    );
    return response;
  }
}
