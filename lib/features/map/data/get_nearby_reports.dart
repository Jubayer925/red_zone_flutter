

import 'package:aj_business26/features/map/model/nearby_reports_model.dart';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';

final class GetNearbyReportsApi {
  static final GetNearbyReportsApi _singleton = GetNearbyReportsApi._internal();
  GetNearbyReportsApi._internal();

  static GetNearbyReportsApi get instance => _singleton;


  Future<NearbyReportsModel> getNearby(dynamic lat, dynamic long) async {
    try {
      Response response = await getHttp(Endpoints.nearbyReports(lat,long));
      if (response.statusCode == 200) {
        final data = NearbyReportsModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
