import 'package:get/get.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/modules/user/home-user/presentation/controller/search-user-controller.dart';

import '../../../user-profile/presentation/controller/vieProfile-client/vieProfile-client-Controller.dart';
import '../../data/data_source/search-user-dataSource.dart';
import 'home-user-controller.dart';

class HomeUserBinding extends Bindings {

  @override
  void dependencies() {
    Get.lazyPut<HomeUserController>(() => HomeUserController());
    Get.put(HallSearchController(HallDataSource(baseUrl: ApiConst.baseUrl)));
  }

}