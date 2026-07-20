import 'package:aj_business26/features/profile/model/profile_model.dart';
import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';

final class GetMyProfileApi {
  static final GetMyProfileApi _singleton = GetMyProfileApi._internal();
  GetMyProfileApi._internal();

  static GetMyProfileApi get instance => _singleton;


  Future<ProfileModel> getProfile() async {
    try {
      Response response = await getHttp(Endpoints.getProfile());
      if (response.statusCode == 200) {
        final data = ProfileModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
