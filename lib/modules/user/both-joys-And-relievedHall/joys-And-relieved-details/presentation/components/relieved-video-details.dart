import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/core_components/textUtiles.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import '../../../../../../../core/consts/app_colors.dart';
import '../controller/both-joys-relieved-detail-pinding.dart';
import '../controller/both-joys-relived-details-controller.dart';

//نهائي قسم الافراح
class BothRelivedVideoScreen extends GetView<BothDetailsJoysReHallController> {
  static const name = '/BothRelivedVideoScreen';
  static final page = GetPage(
      name: name,
      page: () => BothRelivedVideoScreen(),
      binding: BothDetailsJoysReHallBinding());

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Padding(
      padding: EdgeInsets.only(top: 28.w, right: 3.w, left: 3.w),
      child: Container(
        height: mq.height * 20,
        width: mq.width * 45,
        decoration: BoxDecoration(color: AppColors.white),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 3.w, top: 1.w),
              child: Row(
                children: [
                  TextUtiles(title: "All videos", fontSize: 17.5),
                ],
              ),
            ),
            SizedBox(
              height: 2.w,
            ),
            Container(
              height: mq.height * 0.73,
              width: mq.width * 0.90,
              // color: Colors.red,
              child: ListView(
                children: [
                  //what  occasion?
                  SizedBox(
                    height: 1.w,
                  ),
                  GridView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,
                        crossAxisSpacing: 1.w,
                        mainAxisSpacing: 2.w,
                        mainAxisExtent: 120,
                      ),
                      itemCount: 2,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(
                              right: 1.w, left: 1.w, bottom: 2.w),
                          child: Row(
                            children: [
                              Container(
                                height: 43.w,
                                width: 43.w,
                                decoration: BoxDecoration(
                                  // color: Colors.cyanAccent,
                                  borderRadius:
                                  BorderRadius.all(Radius.circular(9)),
                                  image: DecorationImage(
                                    image: AssetImage(
                                        'assets/images/aminhall.jpg'),
                                    // استبدل بالصور المناسبة
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 2.w,
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding:EdgeInsets.only(left: 0.5.w),
                                    child: TextUtiles(
                                      title: "New baby party for..",
                                      fontSize: 15,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 2.w,
                                  ),
                                  Padding(
                                    padding:EdgeInsets.only(left: 0.5.w),
                                    child: TextUtiles(
                                        title: "Today at 05:00 pm.",
                                        fontSize: 11,
                                        colorTextStyle: Colors.grey),
                                  ),
                                  SizedBox(
                                    height: 1.w,
                                  ),
                                  Padding(
                                    padding:EdgeInsets.only(left: 0.5.w),
                                    child: Row(
                                      children: [
                                        Icon(Icons.remove_red_eye_rounded,color: Colors.grey,size: 16,),
                                        SizedBox(width: 1.w,),
                                        TextUtiles(
                                            title: "1000 view",
                                            fontSize: 10,
                                            colorTextStyle: Colors.grey
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        );
                      })
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
