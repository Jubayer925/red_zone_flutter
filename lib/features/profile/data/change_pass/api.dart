import 'dart:convert';

import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';


final class ChangePassApi {

  static final  ChangePassApi _singleton = ChangePassApi._internal();

  ChangePassApi._internal();

  static  ChangePassApi get instance => _singleton;

  Future<Map<String, dynamic>> change({
    required String currentPass,
    required String newPass,
    required String confirmPass,
  }) async {
    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "current_password": currentPass,
        "new_password": newPass,
        "new_password_confirmation": confirmPass,
      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.changePassword(), data));

      if (response.statusCode == 200) {
        final data = json.decode(json.encode(response.data));
        return data;

      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      print("Error during signup: $error");
      rethrow;
    }
  }
}
