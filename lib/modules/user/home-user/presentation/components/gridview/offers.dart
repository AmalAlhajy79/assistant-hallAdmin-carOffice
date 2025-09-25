import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';

import '../../../../../../core/consts/app_colors.dart';
import '../../../../../../core/core_components/rating.dart';
import '../../../../../../core/core_components/textUtiles.dart';
import '../../../../both-joys-And-relievedHall/joys-And-relieved-details/presentation/screens/joys-relieved-details-screen.dart';
import '../../../data/data_source/view-Offer-data_source.dart';
import '../../controller/view-Offer-controller.dart';
class Offers extends StatelessWidget {
  Offers({Key? key}) : super(key: key);



  @override
  Widget build(BuildContext context) {
    final box = GetStorage();
    final token = box.read('api_token') ?? '';
    final offerController = Get.put(
      OffersController(
        dataSource: OffersRemoteDataSource(
          dio: Dio(),
          token:token,
        ),
      ),
    );
    return Padding(
      padding: EdgeInsets.only(left: 5.w, right: 7.w, top: 2.5.w),
      child:RefreshIndicator(
        onRefresh: () async {
         await  offerController.fetchOffers();
        },
        child: Container(
          height: 62.w,
          width: 90.w,
          color: Colors.white70,
          child: Obx(() {
            if (offerController.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            if (offerController.errorMessage.isNotEmpty) {
              return Center(child: Text(offerController.errorMessage.value));
            }

            if (offerController.offers.isEmpty) {
              return const Center(child: Text('لا توجد عروض متاحة حاليًا'));
            }

            return ListView(
              children: [
                GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 1.w,
                    mainAxisSpacing: 2.w,
                    childAspectRatio: 1,
                    mainAxisExtent: 195,
                  ),
                  itemCount: offerController.offers.length,
                  itemBuilder: (context, index) {
                    final offer = offerController.offers[index];
                    final hall = offer.hall;

                    return Padding(
                      padding: EdgeInsets.only(right: 0.5.w, left: 0.1.w),
                      child: InkWell(
                        onTap: () {
                         // Get.toNamed(BothDetailsJoysReHallScreen.name);
                        },
                        child: Stack(
                          alignment: Alignment.topLeft,
                          children: [
                            // ✅ الصورة أو الأيقونة
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(9),
                                color: Colors.grey.shade300,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(9),
                                child: hall.hallImage != null && hall.hallImage!.isNotEmpty
                                    ? Image.network(
                                  '${ApiConst.urlImage}/${hall.hallImage!}',
                                  headers: {
                                    'ngrok-skip-browser-warning': 'true',
                                  },
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                  errorBuilder: (context, error, stackTrace) {
                                    return _buildPlaceholderIcon();
                                  },
                                )
                                    : _buildPlaceholderIcon(),
                              ),
                            ),

                            // ✅ أيقونة المفضلة
                            Positioned(
                              left: 1.2.w,
                              top: 1.w,
                              child: InkWell(
                                onTap: () {},
                                child: Container(
                                  height: 6.w,
                                  width: 6.w,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.favorite_border,
                                    size: 4.w,
                                  ),
                                ),
                              ),
                            ),

                            // ✅ قيمة العرض
                            Positioned(
                              right: 1.2.w,
                              top: 1.w,
                              child: InkWell(
                                onTap: () {},
                                child: Container(
                                  height: 9.w,
                                  width: 9.w,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade200,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      '${offer.offerVal}%',
                                      style: const TextStyle(
                                        color: Colors.red,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            // ✅ معلومات القاعة والعرض
                            Positioned(
                              bottom: 1.5.w,
                              left: 1.5.w,
                              right: 1.5.w,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withAlpha(140),
                                  borderRadius: BorderRadius.circular(9),
                                ),
                                padding: EdgeInsets.only(left: 2.w, top: 0.75.w, bottom: 0.2.w),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        TextUtiles(
                                          title: hall.name,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 2),
                                    TextUtiles(
                                      title: 'From: ${offer.startOffer.split(" ").first}',
                                      fontSize: 10.5,
                                      colorTextStyle: AppColors.zayteGamiq,
                                    ),
                                    SizedBox(height: 2),
                                    TextUtiles(
                                      title: 'To: ${offer.endOffer.split(" ").first}',
                                      fontSize: 10.5,
                                      colorTextStyle: AppColors.zayteGamiq,
                                    ),
                                    SizedBox(height: 2),
                                    RatingContainer(),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}

Widget _buildPlaceholderIcon() {
  return const Center(
    child: Icon(
      Icons.meeting_room,
      size: 40,
      color: Colors.grey,
    ),
  );
}


