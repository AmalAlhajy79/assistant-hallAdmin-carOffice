import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../../../../../../../core/core_components/app_scaffold.dart';
import '../../../../../../../core/core_components/button.dart';
import '../../../../../../../core/core_components/textUtiles.dart';
import '../controller/services-both-Jo-Re/services-both-Jo-Re-binding.dart';
import '../controller/services-both-Jo-Re/services-both-Jo-Re-hall-Controller.dart';

class PromoVideoServicesScreen extends GetView<BothJoysReHallController> {
  static const name = '/PromoVideoServicesScreen';
  static final page = GetPage(
      name: name,
      page: () => PromoVideoServicesScreen(),
      binding: BothJoysReHallBinding());
  final BothJoysReHallController controller =
  Get.put(BothJoysReHallController());

  @override
  Widget build(BuildContext context) {
    Get.lazyPut<BothJoysReHallController>(() => BothJoysReHallController());
    var mq = MediaQuery.of(context).size;
    return AppScaffold(
      body: Padding(
        padding: EdgeInsets.only(left: 1.w, right: 1.w),
        child: Container(
          height: mq.height,
          color: AppColors.zayteFateh,
          child: Column(
            children: [
              Stack(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 0.1.w, right: 0.1.w),
                    child: Container(
                      height: mq.height * 0.58,
                      width: mq.width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(7.w),
                            bottomRight: Radius.circular(7.w)),
                        color: Colors.grey.shade300,
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(
                          left: 1.5.w,
                          right: 12.w,
                          bottom: 83.w,
                        ),
                        child: Container(
                          height: 4.w,
                          width: 4.w,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              IconButton(
                                onPressed: () {
                                  Get.back();
                                },
                                icon: Icon(
                                  Icons.arrow_back_ios_new_sharp,
                                  color: Colors.black,
                                  size: 23,
                                ),
                              ),

                              Padding(
                                padding:  EdgeInsets.only(left: 26.w,top: 1.w),
                                child: TextUtiles(
                                  title: "Promo video",
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 10.w, top: 24.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          //height: 54.w,
                          width: mq.width * 0.73,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(9.w)),
                          ),
                          child: Container(
                            height: 57.8.w,
                            //width: mq.width,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius:
                              BorderRadius.all(Radius.circular(7.w)),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.all(Radius.circular(7.w)),
                              child: Image.asset("assets/images/promo.png",
                                fit: BoxFit.fill,

                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.only(left: 4.w, top: 6.w),
                child: Row(
                  children: [
                    Container(
                      height: 9.2.w,
                      width: 26.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(4.w)),
                        color: Colors.white,
                      ),
                      child: Center(
                          child: TextUtiles(
                            title: "explain",
                            fontSize: 17,
                          )),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 6.6.w, top: 5.w,right: 2.w),
                child: Row(
                  children: [
                    Expanded(
                      child: TextUtiles(
                        title:
                        "The bride\'s dress and groom\'s suit are in the hall, and the bride and groom are present an hour before the party to be photographed,and then the video is shown during the party.",
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        colorTextStyle: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only( top: 12.w,right: 1.w),
                child: ButtonScreen(
                  title: '150 \$',
                  onTap: () {},
                  colorTextStyle: Colors.white,
                  colorContainer: AppColors.zayteGamiq,
                  fontSize: 20,
                  height: 11.4.w,
                  weight: 87.w,
                  borderRadius: BorderRadius.all(Radius.zero),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
