import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hall_gradition/core/consts/app_colors.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import '../../../../../core/core_components/navBar-user-hall.dart';
import '../controller/view-hallPolicy-controller.dart';
import '../controller/view-hallPolicy-pinding.dart';



class ViewHallPolicyScreen extends StatelessWidget {
  static const name = '/ViewHallPolicyScreen';
  static final page = GetPage(
      name: name,
      page: () =>  ViewHallPolicyScreen(),
      binding: PoliciesBinding());
  // RejesterUserControllerrr rejesterUserControllerrr=Get.put(RejesterUserControllerrr());


  final PoliciesHallUserController controller = Get.put(PoliciesHallUserController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding:  EdgeInsets.only(top: 1.w),
          child: Text(
            'privacy policy',
            style: TextStyle(fontFamily: 'Arial', fontSize: 19, fontWeight: FontWeight.w500),
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.zayteFateh,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await controller.fetchPolicies();
        },
        child: Container(
          color: AppColors.zayteFateh,
          padding: EdgeInsets.all(20),
          child: Obx(() {
            if (controller.isLoading.value) {
              return Center(child: CircularProgressIndicator());
            }
            if (controller.errorMessage.isNotEmpty) {
              return Center(child: Text(controller.errorMessage.value));
            }
            if (controller.policies.isEmpty) {
              return Center(child: Text('No policies found.'));
            }

            return Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListView(
                children: controller.policies.map((policy) {
                  return
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding:  EdgeInsets.only(top: 2.w),
                            child: Text('● ', style: TextStyle(fontSize: 7)),
                          ),
                          SizedBox(width: 5,),
                          Expanded(
                            child: Text(
                              policy.description,
                              style: TextStyle(fontSize: 16),
                              textAlign: TextAlign.left,
                              textDirection: TextDirection.ltr,
                            ),
                          ),
                        ],
                      ),
                    );

                }).toList(),
              ),
            );
          }),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(left: 5.w, right: 5.w, bottom: 2.w, top: 3.2.w),
        child: UserNavigBarHallDetails(),
      ),
      backgroundColor: AppColors.zayteFateh,
    );
  }
}

