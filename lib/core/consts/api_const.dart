class ApiConst {
  static const _baseUrl ='http://192.168.43.31:8001/api'; //'http://192.168.1.103:8001/api';//'http://192.168.43.31:8001/api'; //'http://127.0.0.1:8001/api';
 // http://127.0.0.1:8001/api/Client/inquiry                                             //'http://192.168.43.31:8004/api';
  static const userProfile = '$_baseUrl/profiles';
  static const storeuserProfile = '$userProfile';

  static String changePasswordAdmin_Hall ='$_baseUrl';

  static String loginHallAdmin ='$_baseUrl/login';

  static String loungeInformationHallAdmin='$_baseUrl/halls';

  static String vereficationAdmin_Hall='$_baseUrl';

  static String EditProfileAdmin_Hall='$_baseUrl';

  static String home_Hall_Admin='$_baseUrl';

  static String notificationAdmin_Hall='$_baseUrl';

  static String sendUserInquiry_hall='$_baseUrl/Client/inquiry';

  String fetchInquiries_response ='$_baseUrl/Client/myInquiries';

  static String updateproviderProfile(int id, String name, String email, String address, String phone_number) =>"";

}
