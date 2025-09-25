import 'package:dio/dio.dart';
import 'package:hall_gradition/core/consts/api_const.dart';

import '../models/nearby-hall-user-model.dart';


class HallsRemoteNearbyDataSource {
  final Dio dio;
  final String token;

  HallsRemoteNearbyDataSource({required this.dio, required this.token});

  Future<List<HallNearby>> fetchNearbyHalls() async {
    final response = await dio.get(ApiConst.nearbyHall,
     // 'http://192.168.43.31:8001/api/Client/nearby',
      options: Options(headers: {
        'Authorization': 'Bearer $token',
        // 'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      }),
    );
    final data = response.data['halls'] as List;
    return data.map((e) => HallNearby.fromJson(e)).toList();
  }
}
