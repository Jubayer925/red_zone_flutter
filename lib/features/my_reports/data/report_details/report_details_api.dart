

import 'package:aj_business26/features/my_reports/model/report_details_model.dart';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';

final class GetMyReportDetailsApi {
  static final GetMyReportDetailsApi _singleton = GetMyReportDetailsApi._internal();
  GetMyReportDetailsApi._internal();

  static GetMyReportDetailsApi get instance => _singleton;


  Future<ReportDetailsModel> getDetails(dynamic id) async {
    try {
      Response response = await getHttp(Endpoints.reportDetails(id));
      if (response.statusCode == 200) {
        final data = ReportDetailsModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
