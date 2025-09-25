import 'package:dio/dio.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/core/network/network_helper.dart';

import '../models/view-hall-policy-datasource.dart';

class PoliciesDataSource {

  Future<PoliciesResponse> fetchPolicies(int hallId) async {
    final response = await NetworkHelper().get(ApiConst.view_hallPolicy(hallId.toString()));//'http://192.168.43.31:8001/api/polices/$hallId');
    return PoliciesResponse.fromJson(response.data);
  }
}
