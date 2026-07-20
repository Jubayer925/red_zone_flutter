import 'dart:convert';

import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';


final class ToggleAlertsApi {

  static final  ToggleAlertsApi _singleton = ToggleAlertsApi._internal();

  ToggleAlertsApi._internal();

  static  ToggleAlertsApi get instance => _singleton;

  Future<Map<String, dynamic>> toggle() async {
    try {
      Response response = await postHttp(Endpoints.toggleAlert());

      if (response.statusCode == 200) {
        return json.decode(json.encode(response.data));
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      print("Error during toggle alert: $error");
      rethrow;
    }
  }
}
