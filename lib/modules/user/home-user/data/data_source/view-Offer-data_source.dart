import 'package:dio/dio.dart';
import 'package:hall_gradition/modules/user/home-user/data/models/view-Offer-model.dart';

import '../../../../../core/consts/api_const.dart';

class OffersRemoteDataSource {
  final Dio dio;
  final String token;

  OffersRemoteDataSource({required this.dio, required this.token});

  Future<List<OfferModel>> getActiveOffers() async {
    final response = await dio.get(
      ApiConst.viewActiveOfferHalls,
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'ngrok-skip-browser-warning': 'true',
        },
      ),
    );

    final data = response.data;
    if (data['status'] == true && data['data'] != null) {
      return (data['data'] as List)
          .map((json) => OfferModel.fromJson(json))
          .toList();
    } else {
      throw Exception('فشل في جلب العروض');
    }
  }
}


// import 'package:dio/dio.dart';
//
// import '../models/view-Offer-model.dart';
//
// class OffersRemoteDataSource {
//   final Dio dio;
//   final String token;
//
//   OffersRemoteDataSource({required this.dio, required this.token});
//
//   Future<List<Offer>> getOffers() async {
//     try {
//       final response = await dio.get(
//         'http://192.168.43.31:8001/api/offer/4',
//         //options: Options(headers: {'Authorization': 'Bearer $token'}),
//       );
//
//       if (response.statusCode == 200) {
//         final List data = response.data;
//         return data.map((json) => Offer.fromJson(json)).toList();
//       } else {
//         throw Exception('Failed to load offers');
//       }
//     } catch (e) {
//       throw Exception('Error fetching offers: $e');
//     }
//   }
// }
//
//
