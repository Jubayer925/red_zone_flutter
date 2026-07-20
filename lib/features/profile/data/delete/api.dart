import 'dart:convert';

import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';


final class DeleteAccountApi {

  static final  DeleteAccountApi _singleton = DeleteAccountApi._internal();

  DeleteAccountApi._internal();

  static  DeleteAccountApi get instance => _singleton;

  Future<Map<String, dynamic>> delete() async {
    try {
      Response response = await postHttp(Endpoints.deleteAccount());

      if (response.statusCode == 200) {
        return json.decode(json.encode(response.data));
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      print("Error during delete: $error");
      rethrow;
    }
  }
}
