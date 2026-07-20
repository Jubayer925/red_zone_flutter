

import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';
import '../../model/my_report_list_model.dart';

final class GetMyReportListApi {
  static final GetMyReportListApi _singleton = GetMyReportListApi._internal();
  GetMyReportListApi._internal();

  static GetMyReportListApi get instance => _singleton;


  Future<MyReportListModel> getList(dynamic status) async {
    try {
      Response response = await getHttp(Endpoints.myReportList(status));
      if (response.statusCode == 200) {
        final data = MyReportListModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
