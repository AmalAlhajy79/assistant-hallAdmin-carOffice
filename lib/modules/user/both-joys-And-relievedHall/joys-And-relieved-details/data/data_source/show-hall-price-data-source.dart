
import 'package:dio/dio.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/core/network/network_helper.dart';

import '../models/show-hall-price-model.dart';

class HallPriceService {
  final Dio _dio = Dio();

  Future<HallPriceModel> fetchHallPrices(int hallId) async {
    final response = await NetworkHelper().get(ApiConst.fetch_hallPriceCardHour(hallId.toString()));//http://192.168.43.31:8001/api/hallPriceCards/$hallId');

    if (response.statusCode == 200) {
      return HallPriceModel.fromJson(response.data);
    } else {
      throw Exception('Failed to load prices');
    }
  }
}
