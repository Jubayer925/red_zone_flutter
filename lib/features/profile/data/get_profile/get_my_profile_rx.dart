import 'dart:developer';
import 'package:aj_business26/features/profile/model/profile_model.dart';
import 'package:dio/dio.dart';
import '../../../../../helpers/all_routes.dart';
import '../../../../../helpers/navigation_service.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import 'get_my_profile.dart';


final class GetMyProfileRx extends RxResponseInt<ProfileModel> {
  final api = GetMyProfileApi.instance;

  GetMyProfileRx({required super.empty, required super.dataFetcher});


  Future<ProfileModel?> getMyProfile() async {
    try {
      ProfileModel data = await api.getProfile();
      print("$data");
      return handleSuccessWithReturn(data);
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }


  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(error.response!.data["message"]);
      } else if (error.response!.statusCode == 401) {
        NavigationService.navigateTo(Routes.loginScreen);
      }
      else {
        ToastUtil.showShortToast(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    return null;
  }
}
