import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/core_components/textUtiles.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import 'package:intl/intl.dart';

import '../../../../../core/consts/app_colors.dart';
import '../../../../../core/core_components/TextFormFeild.dart';
import '../../../../../core/core_components/button.dart';
import '../components/customRowCheckHoures.dart';
import '../controller/booking-binding.dart';
import '../controller/booking-controller.dart';

class BookingUserScreen extends StatelessWidget {
  static const name = '/BookingUserScreen';
  static final page = GetPage(
      name: name,
      page: () => BookingUserScreen(),
      binding: BookingUserBinding());
  final BookingUserController controller = Get.put(BookingUserController());
TextEditingController numberController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Column(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 2.w, right: 4.w, top: 3.w),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back_ios),
                      onPressed: () =>Get.back(), //controller.previousMonth(),
                    ),
                    SizedBox(
                      width: 24.w,
                    ),
                    TextUtiles(
                        title: "Booking",
                        fontSize: 18,
                        fontWeight: FontWeight.w500),
                  ],
                ),
              ),

              Container(
                height: 154.w,
                child: ListView(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 4.w, right: 4.w,top: 2.5.w),
              child: Container(
          height: 80.w,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(2.w)),
              border: Border(
                  top: BorderSide(width: 1),
                  left: BorderSide(width: 1),
                  right: BorderSide(width: 1),
                  bottom: BorderSide(width: 1))),
          padding: EdgeInsets.all(1),
          child: Padding(
            padding: EdgeInsets.only(left: 5.w, right: 5.w),
            child: Column(
              children: [
                Padding(
                  padding:
                  EdgeInsets.only(left: 1.5.w, right: 1.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back_ios, size: 14),
                        onPressed: () => controller.previousMonth(),
                      ),
                      Obx(() {
                        return Row(
                          children: [
                            Text(
                              DateFormat('MMMM')
                                  .format(controller.currentDate.value),
                              style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              width: 1.w,
                            ),
                            Text(
                              controller.currentDate.value.year.toString(),
                              style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        );
                      }),
                      IconButton(
                        icon: Icon(Icons.arrow_forward_ios, size: 15),
                        onPressed: () => controller.nextMonth(),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.only(top: 3.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      TextUtiles(
                        title: 'S',
                        fontSize: 12,
                        colorTextStyle: Colors.green,
                      ),
                      TextUtiles(
                        title: 'M',
                        fontSize: 12,
                        colorTextStyle: Colors.green,
                      ),
                      TextUtiles(
                        title: 'T',
                        fontSize: 12,
                        colorTextStyle: Colors.green,
                      ),
                      TextUtiles(
                        title: 'W',
                        fontSize: 12,
                        colorTextStyle: Colors.green,
                      ),
                      TextUtiles(
                        title: 'T',
                        fontSize: 12,
                        colorTextStyle: Colors.green,
                      ),
                      TextUtiles(
                        title: 'F',
                        fontSize: 12,
                        colorTextStyle: Colors.green,
                      ),
                      TextUtiles(
                        title: 'S',
                        fontSize: 12,
                        colorTextStyle: Colors.green,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Obx(() {
                    final days = controller.getDaysWithEmptySpaces();
                    return GridView.builder(
                      gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 7,
                        childAspectRatio: 1.5,
                      ),
                      itemCount: days.length,
                      itemBuilder: (context, index) {
                        return Center(
                          child: TextUtiles(
                            title: days[index],
                            fontSize: 12,
                          ),
                        );
                      },
                    );
                  }),
                ),
              ],
            ),
          ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(left: 6.w, right: 5.w, top: 3.5.w),
              child: Row(
          children: [
            Icon(Icons.people_alt_outlined),
            SizedBox(width: 2.w),
            TextUtiles(
              title: "Number of people",
              fontSize: 19,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(width: 11.w),


            Container(
              height: 12.w,
              width: 16.w,
              color: Colors.white,
              child: Center(
                child: TextFormField(
                  keyboardType: TextInputType.number,
                  controller: numberController,
                  textAlignVertical: TextAlignVertical.center,
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    hintText: '0',
                    filled: true,
                    fillColor: AppColors.gerysuggest,
                    hintStyle: TextStyle(
                      color: Colors.black87,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent),

                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent),
                    ),
                  ),
                  style: TextStyle(fontSize: 15),
                ),
              ),
            ),
          ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 5.w, right: 5.w,top: 2.5.w),
              child: Row(
          children: [
            ButtonScreen(
              title: 'note',
              onTap: () {},
              colorTextStyle: Colors.white,
              colorContainer: AppColors.zayteGamiq,
              fontSize: 11.4,
              height: 6.w,
              weight: 14.4.w,
            ),
          ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(right: 5.w, top: 3.w, left: 7.w),
              child: Row(
          children: [
            Expanded(
              child: TextUtiles(
                  title:
                  "if you want to increase the time,you can choose from the available additional hours.",
                  fontSize: 13,fontWeight: FontWeight.w400,colorTextStyle: Colors.black87),
            ),
          ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 9.w, right: 5.w, top: 3.5.w,),
              child: Column(
          children: [
            CustomRow(text: '1 hour', index: 1, controller: controller,price: "20\$"),
            SizedBox(height: 0.6.w),
            CustomRow(text: '2 hour', index: 2, controller: controller,price: "40\$",),
          ],
              ),
            ),

            Padding(
              padding: EdgeInsets.only( left: 7.1.w,right: 7.1.w,top: 7.w),
              child: ButtonScreen(
          title: 'Send',
          onTap: () {},
          colorTextStyle: Colors.white,
          colorContainer: AppColors.zayteGamiq,
          fontSize: 19,
          height: 11.4.w,
          weight: 87.w,
          borderRadius: BorderRadius.all(Radius.zero),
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
    );
  }
}
