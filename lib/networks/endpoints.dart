

const String baseUrl = "https://ajbusiness.thesyndicates.team/api";

class Endpoints {
  Endpoints._();



  ///>>>>>>>>>>>>>>>>>>>>> auth and forget >>>>>>>>>>>>>>>>>>>>>>>>>
  static String login() => "/login";
  static String signUp() => "/register";
  static String verifyEmail() => "/register/verify-otp";


  static String createReport() => "/report/store";
  static String nearbyReports(dynamic lat, dynamic long) => "/report/nearby?latitude=$lat&longitude=$long";
  static String myReportList(dynamic status) => "/report/list?status=$status";
  static String reportDetails(dynamic id) => "/report/details/$id";


  static String getProfile() => "/profile";
  static String updateProfile() => "/profile/update";
  static String changePassword() => "/profile/change-password";
  static String toggleAlert() => "/profile/toggle-alerts";
  static String deleteAccount() => "/profile/delete-account";

}

final class PaymentGateway {
  PaymentGateway._();
  static String gateway() => "/create-payment-intent";
}

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = "Accept";
  static const APP_KEY = "App-Key";
  static const ACCEPT_LANGUAGE = "Accept-Language";
  static const ACCEPT_LANGUAGE_VALUE = "pt";
  static const APP_KEY_VALUE = String.fromEnvironment("APP_KEY_VALUE");
  static const ACCEPT_TYPE = "application/json";
  static const AUTHORIZATION = "Authorization";
  static const CONTENT_TYPE = "content-Type";
}
