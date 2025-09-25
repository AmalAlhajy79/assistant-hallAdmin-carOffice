
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/core/network/network_helper.dart';

import '../models/view-all-hallsModel.dart';

// خدمة جلب البيانات من API
class ApiService {
  Future<List<ViewAllHallsModel>> fetchHalls() async {
    try {
      final response = await NetworkHelper().get(ApiConst.fetchAll_Halls_User);
      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data.map((json) => ViewAllHallsModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load halls');
      }
    } catch (e) {
      rethrow;
    }
  }
}
//
// class ApiService {
//   Future<List<ViewAllHallsModel>> fetchHalls() async {
//     try {
//       final response = await NetworkHelper().get(ApiConst.fetchAll_Halls_User);
//       if (response.statusCode == 200) {
//         print('succes......');
//         print(response.data);
//         List<dynamic> data = response.data;
//         return data.map((json) => ViewAllHallsModel.fromJson(json)).toList();
//       } else {
//         print('error......');
//         throw Exception('Failed to load halls');
//       }
//     } catch (e) {
//       rethrow;
//     }
//   }
// }
