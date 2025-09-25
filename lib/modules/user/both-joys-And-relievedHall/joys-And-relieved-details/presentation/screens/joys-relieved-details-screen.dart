import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/consts/app_colors.dart';
import 'package:hall_gradition/core/core_components/textUtiles.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import '../../../../../../core/core_components/app_scaffold.dart';
import '../../../../../../core/core_components/button.dart';
import '../../../../../../core/core_components/navBar-user-hall.dart';
import '../../../../../../core/core_components/rating.dart';
import '../../../../home-user/presentation/components/bottomNavigation.dart';
import '../../../../joys-hall/services-hall/services-joys-hall/presentation/screens/Joys-Hall-Services-screen.dart';
import '../controller/both-joys-relieved-detail-pinding.dart';
import 'joys-reliev-details-photo.dart';
import 'joys-reliev-details-video.dart';


class BothDetailsJoysReHallScreen extends StatelessWidget {
  // const WaitHallAdminScreen({Key? key}) : super(key: key);

  static const name = '/BothDetailsJoysReHallScreen';
  static final page = GetPage(
      name: name,
      page: () => BothDetailsJoysReHallScreen(),
      binding: BothDetailsJoysReHallBinding());

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return AppScaffold(
      body: Container(
        //color: Colors.grey.shade300,
        child: Column(
          children: [
            Padding(
              padding:
              EdgeInsets.only(left: 3.5.w, top: 3.4.w, right: 4.w, bottom: 1.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(onPressed: (){Get.back();}, icon: Icon(Icons.arrow_back_ios)),
                  Column(
                    mainAxisAlignment:MainAxisAlignment.center,
                    children: [
                      TextUtiles(
                        title: "Al-Shame Place Hall",
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                      ),
                      RatingContainer()
                    ],
                  ),
                  CircleAvatar(
                      backgroundImage:
                      AssetImage("assets/images/hall1.jpg"),
                      maxRadius: 4.5.w),
                ],
              ),
            ),
            Container(

              child: Stack(
                children: [
                 // SizedBox(height: 1.w,),
                  Padding(
                    padding: EdgeInsets.only( left: 4.w, right: 5.w),
                    child: Container(
                      height: 135.w,
                      width: mq.width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          // bottomLeft: Radius.circular(6.w),
                          // bottomRight: Radius.circular(6.w),

                        ),
                      ),
                      child: Stack(
                        children: [
                          Container(
                            height: 127.w,
                            width: mq.width,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(6.w),
                                bottomRight: Radius.circular(6.w),

                              ),
                              color: Colors.white,
                              border: Border(
                                right: BorderSide(
                                  width: 0.5,
                                  color: Colors.grey,
                                ),
                                left: BorderSide(
                                  width: 0.5,
                                  color: Colors.grey,
                                ),
                                bottom: BorderSide(
                                  width:0.6,
                                  color: Colors.grey,
                                ),
                              ),
                            ),

                          ),
                          ListView(
                            children: [
                              Container(
                                height: 128.w,
                                width: mq.width,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(6.w),
                                      bottomRight: Radius.circular(6.w),

                                    ),
                                    color: Colors.white,
                                    border: Border(
                                      right: BorderSide(
                                        width: 0.5,
                                        color: Colors.grey,
                                      ),
                                      left: BorderSide(
                                        width: 0.5,
                                        color: Colors.grey,
                                      ),
                                      bottom: BorderSide(
                                        width:0.6,
                                        color: Colors.grey,
                                      ),
                                    ),
                                ),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 1.w,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(right: 2.w,left: 2.w),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          Container(
                                            height: 40.w,
                                            width: mq.width*0.85,
                                            decoration: BoxDecoration(
                                              color: AppColors.white,

                                            ),
                                            child: Container(
                                              //height: 50.w,
                                              //width: mq.width,
                                              child: Image.asset("assets/images/hall1.jpg",
                                                  fit: BoxFit.fitWidth),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 3.w,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(left: 4.w),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.house_siding_rounded,
                                            size: 21,
                                          ),
                                          SizedBox(
                                            width: 3.w,
                                          ),
                                          TextUtiles(
                                              title: "A hall for weddings and funerals",
                                              fontSize: 12.5,
                                              colorTextStyle: Colors.black87.withAlpha(170)),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 2.5.w,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(left: 4.w),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.place_outlined,
                                            size: 22,
                                          ),
                                          SizedBox(
                                            width: 3.w,
                                          ),
                                          TextUtiles(
                                              title: "Syria, Damascus, Mezzeh",
                                              fontSize: 12.5,
                                              colorTextStyle: Colors.black87.withAlpha(170)),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 2.5.w,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(left: 4.w),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.people_alt_rounded,
                                            size: 21,
                                          ),
                                          SizedBox(
                                            width: 3.w,
                                          ),
                                          TextUtiles(
                                              title: "300 person",
                                              fontSize: 12.5,
                                              colorTextStyle: Colors.black87.withAlpha(170)),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 2.5.w,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(left: 4.w),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.phone_outlined,
                                            size: 21,
                                          ),
                                          SizedBox(
                                            width: 3.w,
                                          ),
                                          TextUtiles(
                                              title: "0987654321",
                                              fontSize: 12.5,
                                              colorTextStyle:
                                              Colors.black87.withAlpha(170)),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 2.5.w,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(left: 4.w),
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.access_time,
                                            size: 21,
                                          ),
                                          SizedBox(
                                            width: 3.w,
                                          ),
                                          TextUtiles(
                                              title: "open now",
                                              fontSize: 12.5,
                                              colorTextStyle: Colors.green.withAlpha(170)),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 4.w,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only( left: 4.w,right: 5.w),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Stack(
                                            children: [
                                              Container(
                                                height: 27.w,
                                                width: 32.w,
                                                child: Padding(
                                                  padding:  EdgeInsets.only(left: 9.w,top: 1.w),
                                                  child: TextUtiles(
                                                      title: "price",
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 13.8),
                                                ),
                                                decoration: BoxDecoration(
                                                  color: Colors.grey.shade300,
                                                  borderRadius: BorderRadius.circular(2.w),
                                                ),
                                              ),
                                              Positioned(
                                                bottom: 0,
                                                child: Container(
                                                height: 20.w,
                                                width: 32.w,
                                                child: Padding(
                                                  padding:  EdgeInsets.only(left: 2.5.w,top: 1.6.w),
                                                  child: Column(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          TextUtiles(
                                                              title: "2 hours:",
                                                              fontWeight: FontWeight.w400,
                                                              fontSize: 12),
                                                          SizedBox(width: 2.w,),
                                                          TextUtiles(
                                                              title: "20 \$",
                                                              fontWeight: FontWeight.w600,
                                                              fontSize: 12),
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          TextUtiles(
                                                              title: "3 hours:",
                                                              fontWeight: FontWeight.w400,
                                                              fontSize: 12),
                                                          SizedBox(width: 2.w,),
                                                          TextUtiles(
                                                              title: "30 \$",
                                                              fontWeight: FontWeight.w600,
                                                              fontSize: 12),
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          TextUtiles(
                                                              title: "4 hours:",
                                                              fontWeight: FontWeight.w400,
                                                              fontSize: 12),
                                                          SizedBox(width: 2.w,),
                                                          TextUtiles(
                                                              title: "40 \$",
                                                              fontWeight: FontWeight.w600,
                                                              fontSize: 12),
                                                        ],
                                                      ),
                                                      SizedBox(height: 1.w,),
                                                    ],
                                                  ),
                                                ),
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.circular(2.w),
                                                    border: Border(
                                                      right: BorderSide(
                                                        width: 0.5,
                                                        color: Colors.grey,
                                                      ),
                                                      left: BorderSide(
                                                        width: 0.5,
                                                        color: Colors.grey,
                                                      ),
                                                      bottom:BorderSide(
                                                        width: 0.5,
                                                        color: Colors.grey,
                                                      ),
                                                      top: BorderSide(
                                                        width: 0.5,
                                                        color: Colors.grey,
                                                      ),
                                                    ),
                                                ),
                                              ),)
                                            ],
                                          ),

                                          Stack(
                                            children: [
                                              Container(
                                                height: 27.w,
                                                width: 45.w,
                                                child: Padding(
                                                  padding:  EdgeInsets.only(left: 9.w,top: 1.w),
                                                  child: TextUtiles(
                                                      title: "Available events",
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 13.8),
                                                ),
                                                decoration: BoxDecoration(
                                                  color: Colors.grey.shade300,
                                                  borderRadius: BorderRadius.circular(2.w),
                                                ),
                                              ),
                                              Positioned(
                                                bottom: 0,
                                                child: Container(
                                                  height: 20.w,
                                                  width: 45.w,
                                                  child: Padding(
                                                    padding:  EdgeInsets.only(left: 3.5.w,top: 1.6.w),
                                                    child: Column(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Row(
                                                          children: [
                                                            TextUtiles(
                                                                title: ".",
                                                                fontWeight: FontWeight.w900,
                                                                fontSize: 13),
                                                            SizedBox(width: 2.w,),
                                                            TextUtiles(
                                                                title: "Womens meeting",
                                                                fontWeight: FontWeight.w400,
                                                                fontSize: 12),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            TextUtiles(
                                                                title: ".",
                                                                fontWeight: FontWeight.w900,
                                                                fontSize: 13),
                                                            SizedBox(width: 2.w,),
                                                            TextUtiles(
                                                                title: "Receiving pilgrims",
                                                                fontWeight: FontWeight.w400,
                                                                fontSize: 12),
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            TextUtiles(
                                                                title: ".",
                                                                fontWeight: FontWeight.w900,
                                                                fontSize: 13),
                                                            SizedBox(width: 2.w,),
                                                            TextUtiles(
                                                                title: "Consolation",
                                                                fontWeight: FontWeight.w400,
                                                                fontSize: 12),
                                                          ],
                                                        ),
                                                        SizedBox(height: 1.w,),
                                                      ],
                                                    ),
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius: BorderRadius.circular(2.w),
                                                    border: Border(
                                                      right: BorderSide(
                                                        width: 0.5,
                                                        color: Colors.grey,
                                                      ),
                                                      left: BorderSide(
                                                        width: 0.5,
                                                        color: Colors.grey,
                                                      ),
                                                      bottom:BorderSide(
                                                        width: 0.5,
                                                        color: Colors.grey,
                                                      ),
                                                      top: BorderSide(
                                                        width: 0.5,
                                                        color: Colors.grey,
                                                      ),
                                                    ),
                                                  ),
                                                ),)
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 3.7.w,
                                    ),
                                    Padding(
                                      padding:  EdgeInsets.only(left: 4.2.w,right: 4.2.w),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                        children: [
                                          Expanded(
                                            child: ButtonScreen(
                                                title: 'Photo',
                                                onTap: () {
                                                Get.toNamed(BothRe_JoysHallPhotoScreen.name);
                                                },
                                                colorTextStyle: Colors.black,
                                                colorContainer: Colors.grey.shade300,
                                                fontSize: 13.4,
                                                height: 8.7.w,
                                              borderRadius: BorderRadius.all(Radius.circular(7)),
                                                fontWeight: FontWeight.w500,
                                              
                                              ),

                                          ),
                                          SizedBox(
                                            width: 2.4.w,
                                          ),
                                          Expanded(
                                            child: ButtonScreen(
                                              title: 'Video',
                                              onTap: () {
                                              Get.toNamed(BothRe_JoysHallVideoScreen.name);
                                              },
                                              colorTextStyle: Colors.black,
                                              colorContainer: Colors.grey.shade300,
                                              fontSize: 13.4,
                                              height: 9.8.w,
                                              borderRadius: BorderRadius.all(Radius.circular(7)),
                                              fontWeight: FontWeight.w500,
                                            ),

                                          ),
                                          SizedBox(
                                            width: 2.4.w,
                                          ),
                                          Expanded(
                                            child: ButtonScreen(
                                              title: 'Service',
                                              onTap: () {
                                               Get.toNamed(JoysHallServicesScreen.name);
                                              },
                                              colorTextStyle: Colors.black,
                                              colorContainer: Colors.grey.shade300,
                                              fontSize: 13.4,
                                              height: 9.8.w,
                                              borderRadius: BorderRadius.all(Radius.circular(7)),
                                              fontWeight: FontWeight.w500,
                                            ),

                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 3.5.w,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 3.7.w,
                              ),
                              Padding(
                                padding:  EdgeInsets.only(left: 4.2.w,right: 4.2.w,bottom: 0.5.w),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(
                                      child: ButtonScreen(
                                        title: 'Booking a viewing',
                                        onTap: () {

                                        },
                                        colorTextStyle: Colors.white,
                                        colorContainer: AppColors.zayteGamiq,
                                        fontSize: 14.5,
                                        height: 10.w,
                                        borderRadius: BorderRadius.all(Radius.circular(7)),
                                        fontWeight: FontWeight.w500,
                                      ),

                                    ),
                                    SizedBox(
                                      width: 2.4.w,
                                    ),
                                    Expanded(
                                      child: ButtonScreen(
                                        title: 'Booking now',
                                        onTap: () {

                                        },
                                        colorTextStyle: Colors.white,
                                        colorContainer: AppColors.zayteGamiq,
                                        fontSize: 14.5,
                                        height: 10.w,
                                        borderRadius: BorderRadius.all(Radius.circular(7)),
                                        fontWeight: FontWeight.w500,
                                      ),

                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          
            Padding(
              padding: EdgeInsets.only(left: 5.w, right: 5.w, bottom: 2.w,top: 3.2.w),
              child: UserNavigBarHallDetails(),
            ),
          ],
        ),
      ),

    );
  }
}
