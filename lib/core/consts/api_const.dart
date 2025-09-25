class ApiConst {

  static const baseUrl ='https://6a57434a0850.ngrok-free.app/api';//'https://3b2a2e54c680.ngrok-free.app/api';
     //https:   بيشتغل البروفايل
     //http:   بيشتغل الباقي
     //'http://192.168.43.31:8001/api'; //'http://192.168.1.100:8001/api';//'http://192.168.43.31:8001/api'; //'http://127.0.0.1:8001/api';
 // https://be58-185-182-194-245.ngrok-free.app/api/                                             //'http://192.168.43.31:8004/api';


  static const urlImage='https://6a57434a0850.ngrok-free.app/';//"https://3b2a2e54c680.ngrok-free.app/";
  // urlImage="https  شغال للصورة  urlImage="https://2098-212-102-51-251.ngrok-free.app/";
  static const userProfile = '$baseUrl/profiles';
  static String changePasswordAdmin_Hall ='$baseUrl';

  static String loginHallAdmin ='$baseUrl/login';

  static String loungeInformationHallAdmin='$baseUrl/halls';

  static String vereficationAdmin_Hall='$baseUrl';

  static String EditProfileAdmin_Hall='$baseUrl';

  static String send_User_Review='$baseUrl/Client/reviews';

  static String booking_user_hall='$baseUrl/Booking/bookings';

  static String fetch_UserBookingHall='$baseUrl/Client/myBookings';

  static String allNotificationHallAdmin='$baseUrl/notifications';

  static String user_fetchAllOffices='$baseUrl/office/showoffice';

  static String fetch_statistic_HallAdmin='$baseUrl/Owner-dashboard/statistics';

  static String show_Profile='$baseUrl/user/profile';

  static String updateAdminProfile='$baseUrl/user/update';

  static String nearbyHall='$baseUrl/Client/nearby';

  static String viewActiveOfferHalls='$baseUrl/activeOfferHalls';

  static String carSer_showmyoffice='$baseUrl/office/showmyoffice';

  static String add_new_office='$baseUrl/office';

  static String user_show_allRequest_from_carOffice(int IdCarOffice,int userId)=>'$baseUrl/office/show/$IdCarOffice/$userId';

  static String viewEventImage(String hallId)=>'$baseUrl/halls/eventImages/$hallId';

  static String booking_car(int officeId, int IdService)=>'$baseUrl/office/addreq/$IdService/$officeId';

  static String fetchUserReviews(String hallId)=>'$baseUrl/halls/$hallId/reviews';

  static var fetchAll_Halls_User='$baseUrl/halls';

  static String home_Hall_Admin(int hallId)=>'$baseUrl/halls/$hallId';

  static String notificationAdmin_Hall='$baseUrl';

  static String sendUserInquiry_hall='$baseUrl/Client/inquiry';

  String fetchInquiries_response(String hallId) =>'$baseUrl/Client/myInquiries/$hallId';

  static String register='$baseUrl/register';

  static String getMyHallsAdmin='$baseUrl/owner/myhall';

  static String fetchAssistant(int hall_id) => '$baseUrl/halls/$hall_id/employees';

  static String fetchPendingAssistant='$baseUrl/owner/getStaffReqs';

  static String rejectedAssistant(int id) => '$baseUrl/owner/staffReqs/$id';

  static String approvedAssistant(int id) => '$baseUrl/owner/staffReqs/$id';

  static String deleteAssistant(int id) => '$baseUrl/halls/employee/$id';

  static String fetch_user_detailsOneHall(int hallId) => '$baseUrl/halls/$hallId';

  static String showtime_Booking(int hallId) => '$baseUrl/showtime/$hallId';

  static String delete_booking(int id) => '$baseUrl/Booking/bookings/$id/request-delete';

  static String user_ShowServices(int hallId) => '$baseUrl/showserv/$hallId';

  static String user_getOfficeDetails(int officeId)=> '$baseUrl/office/detailoffice/$officeId';

  static String conferm_userBooking_afterPayment(int bookingId) => '$baseUrl/Booking/bookings/$bookingId/confirm';

  static String viewEventVedio(String hallId)  => '$baseUrl/halls/eventVideos/$hallId';

  static String fetch_hallPriceCardHour(String hallId)  => '$baseUrl/hallPriceCards/$hallId';

  static String view_hallPolicy(String hallId) => '$baseUrl/polices/$hallId';

  static String view_userInquery(String hallId) => '$baseUrl/Client/myInquiries/$hallId';

  static String send_user_complaint(int id)  => '$baseUrl/Client/complaint/$id';

  //static String fetch_hallAdmin_policy(int hallId) => '$baseUrl/polices/$hallId';

  static String user_view_myDetails_request(int booking_request_id)=> '$baseUrl/Client/complaint/$booking_request_id';

  static String confirm_delete_booking(int bookingId)  => '$baseUrl/Booking/bookings/$bookingId/confirm-delete';
}
