import 'package:aj_business26/features/my_reports/model/report_details_model.dart';
import 'package:aj_business26/features/profile/model/profile_model.dart';
import 'package:rxdart/rxdart.dart';
import '../features/auth/data/login_data/rx.dart';
import '../features/auth/data/signUp_data/rx.dart';
import '../features/auth/data/verify_email/rx.dart';
import '../features/map/data/get_nearby_reports_rx.dart';
import '../features/map/model/nearby_reports_model.dart';
import '../features/my_reports/data/my_report_list/my_report_list_rx.dart';
import '../features/my_reports/data/report_details/report_details_rx.dart';
import '../features/my_reports/model/my_report_list_model.dart';
import '../features/new_report/data/create_new_report/new_report_rx.dart';
import '../features/profile/data/change_pass/rx.dart';
import '../features/profile/data/delete/rx.dart';
import '../features/profile/data/edit_profile/rx.dart';
import '../features/profile/data/get_profile/get_my_profile_rx.dart';
import '../features/profile/data/toggle_alerts/rx.dart';

LogInApiRx logInApiRxObj = LogInApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

RegisterApiRx registerApiRxObj = RegisterApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

VerifyEmailApiRx verifyEmailApiRxObj = VerifyEmailApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

NewReportRx newReportRxObj = NewReportRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

EditProfileRx editProfileRxObj = EditProfileRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

ChangePassRx changePassRxObj = ChangePassRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

ToggleAlertsRx toggleAlertsRxObj = ToggleAlertsRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

DeleteAccountRx deleteAccountRxObj = DeleteAccountRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);




/// ==============================

GetMyReportListRx getMyReportListRxRxObj = GetMyReportListRx(
  empty:  MyReportListModel(),
  dataFetcher: BehaviorSubject<MyReportListModel>(),
);

GetMyReportDetailsRx getMyReportDetailsRxObj = GetMyReportDetailsRx(
  empty:  ReportDetailsModel(),
  dataFetcher: BehaviorSubject<ReportDetailsModel>(),
);

GetMyProfileRx getMyProfileRxObj = GetMyProfileRx(
  empty:  ProfileModel(),
  dataFetcher: BehaviorSubject<ProfileModel>(),
);

GetNearbyReportRx getNearbyReportRxObj = GetNearbyReportRx(
  empty:  NearbyReportsModel(),
  dataFetcher: BehaviorSubject<NearbyReportsModel>(),
);