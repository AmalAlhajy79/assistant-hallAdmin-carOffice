// controllers/hall_price_controller.dart

import 'package:get/get.dart';
import '../../data/data_source/show-hall-price-data-source.dart';
import '../../data/models/show-hall-price-model.dart';
class HallPriceController extends GetxController {
  var hallPrices = <Price>[].obs;
  var isLoading = false.obs;
  var hallType = ''.obs;

  final HallPriceService _service = HallPriceService();

  Future<void> loadHallPrices(int hallId, String type) async {
    try {
      isLoading(true);
      hallType.value = type;
      var data = await _service.fetchHallPrices(hallId);
      hallPrices.value = data.prices; // ← هنا لازم تكون قائمة Prices
      print("Loaded prices: ${hallPrices.length}"); // للتأكد
    } finally {
      isLoading(false);
    }
  }

  List<Price> get hourPrices => hallPrices.where((p) => p.type == "hours").toList();
  List<Price> get cardPrices => hallPrices.where((p) => p.type == "cards").toList();
}

// class HallPriceController extends GetxController {
//   var hallPrices = <Price>[].obs;
//   var isLoading = true.obs;
//
//   // Define hall type: "sorrows", "joys", or "both"
//   var hallType = ''.obs;
//
//   final HallPriceService _service = HallPriceService();
//
//   Future<void> loadHallPrices(int hallId, String type) async {
//     try {
//       isLoading(true);
//       hallType.value = type;
//       var data = await _service.fetchHallPrices(hallId);
//       hallPrices.value = data.prices;
//     } finally {
//       isLoading(false);
//     }
//   }
//
//   List<Price> get hourPrices =>
//       hallPrices.where((p) => p.type == "hours").toList();
//   List<Price> get cardPrices =>
//       hallPrices.where((p) => p.type == "cards").toList();
// }




//
// class HallPriceController extends GetxController {
//   var hallPrices = <Price>[].obs;
//   var isLoading = true.obs;
//
//   // Define hall type: "sorrows", "joys", or "both"
//   var hallType = ''.obs;
//
//   final HallPriceService _service = HallPriceService();
//
//   Future<void> loadHallPrices(int hallId, String type) async {
//     try {
//       isLoading(true);
//       hallType.value = type;
//       var data = await _service.fetchHallPrices(hallId);
//       hallPrices.value = data.prices;
//     } finally {
//       isLoading(false);
//     }
//   }
//
//   List<Price> get hourPrices => hallPrices.where((p) => p.type == "hours").toList();
//   List<Price> get cardPrices => hallPrices.where((p) => p.type == "cards").toList();
// }
