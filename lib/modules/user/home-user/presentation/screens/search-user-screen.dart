import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/core/consts/app_colors.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';

import '../../data/models/search-user-model.dart';
import '../controller/search-user-controller.dart';

class SearchScreen extends StatelessWidget {
  final HallSearchController controller = Get.find<HallSearchController>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController capacityController = TextEditingController();
  final TextEditingController locationController = TextEditingController();

  SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Halls", style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w600,color: Colors.black87),),
        centerTitle: true,
        backgroundColor: AppColors.zayteFateh,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon:  Padding(
            padding:  EdgeInsets.only(left: 5.5.w),
            child: Icon(Icons.arrow_back_ios, size: 20),
          ),
        ),
      ),
      body: Padding(
        padding:  EdgeInsets.all(16),
        child: Container(
          height: double.infinity,
          child: ListView(
            children: [
              Column(
                children: [
                  SizedBox(height: 3.w,),
                  // 🔍 حقول الإدخال
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: "Hall Name",
                      prefixIcon: Icon(Icons.meeting_room),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: capacityController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: "Capacity",
                      prefixIcon: Icon(Icons.people),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: locationController,
                    decoration: const InputDecoration(
                      labelText: "Location",
                      prefixIcon: Icon(Icons.location_on),
                      border: OutlineInputBorder(),
                    ),
                  ),
                   SizedBox(height: 8.w),
                  // زر البحث
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(

                      onPressed: () {
                        controller.searchHalls(
                          name: nameController.text,
                          location: locationController.text,
                          capacity: capacityController.text.isNotEmpty
                              ? int.tryParse(capacityController.text)
                              : null,
                        );
                      },
                      icon: const Icon(Icons.search,color: Colors.white),
                      label: const Text("Search", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600,color: Colors.white),),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:AppColors.zayteGamiq,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        textStyle: const TextStyle(fontSize: 16),
                        shape: ContinuousRectangleBorder()
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 📝 عرض النتائج
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.5,
                    child: Obx(() {
                      if (controller.isLoading.value) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (controller.errorMessage.isNotEmpty) {
                        return Center(child: Text(controller.errorMessage.value));
                      }
                      if (controller.halls.isEmpty) {
                        return const Center(
                          child: Text(
                            "No results found",
                            style: TextStyle(fontSize: 18),
                          ),
                        );
                      }
                      return ListView.builder(
                        padding: const EdgeInsets.only(bottom: 16),
                        itemCount: controller.halls.length,
                        itemBuilder: (context, index) {
                          Hall hall = controller.halls[index];
                          return HallResultCard(hall: hall);
                        },
                      );
                    }),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 🔹 بطاقة عرض نتيجة صالة
class HallResultCard extends StatelessWidget {
  final Hall hall;

  const HallResultCard({Key? key, required this.hall}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // صورة الصالة
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: hall.hallImage.isNotEmpty
                  ? Image.network(
               ApiConst.urlImage+ hall.hallImage,
                width: 20.w,
                height: 20.w,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) =>
                    Container(
                      width: 20.w,
                      height: 20.w,
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.image_not_supported, size: 40),
                    ),
              )
                  : Container(
                width: 20.w,
                height: 20.w,
                color: Colors.grey.shade300,
                child: const Icon(Icons.image, size: 40),
              ),
            ),
            const SizedBox(width: 16),

            // بيانات الصالة
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hall.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color:Colors.black87//AppColors.zayteGamiq,
                    ),
                  ),
                   SizedBox(height: 1.w),
                  // Wrap(
                  //   spacing: 4,
                    //runSpacing: 6,
                    // children: [
                  Row(
                    children: [Icon(Icons.people, size: 16, color: Colors.grey),
                      SizedBox(width: 1.w,),
                      Text('Capacity: ${hall.capacity}',
                          style: const TextStyle(color: Colors.grey, fontSize: 12,fontWeight: FontWeight.bold)),
                    ],
                  ),
                  Row(
                    children: [Icon(Icons.location_on, size: 16, color: Colors.grey),
                      SizedBox(width: 1.w,),
                      Text( hall.location,
                          style: const TextStyle(color: Colors.grey, fontSize: 12,fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

}
