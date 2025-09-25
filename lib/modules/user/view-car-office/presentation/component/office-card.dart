import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hall_gradition/core/consts/api_const.dart';
import 'package:hall_gradition/core/ui_sizer/app_sizer.dart';
import '../../../../../../core/core_components/textUtiles.dart';
import '../../../view-car-office-details/presentation/controller/car-office-controller.dart';
import '../../../view-car-office-details/presentation/screens/view-car-office-details-screen.dart';
import '../controller/car-office-controller.dart';


class OfficeCard extends StatelessWidget {
  const OfficeCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeUserCarOfficeController());
    UserCarOfficeDetailsController userCarOfficeDetailsController= Get.put(UserCarOfficeDetailsController());
    return Padding(
      padding: EdgeInsets.only(left: 6.w, right: 7.w, top: 2.5.w),
      child: RefreshIndicator(
        onRefresh: () async {
          await controller.fetchOffices();
        },
        child: Container(
          height: 110.w,
          width: 90.w,
          color: Colors.white70,
          child:
            Obx(() {
            if (controller.isLoading.value) {
              return Center(child: CircularProgressIndicator());
            }
            return
              ListView(
              children: [
                GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 2.w,
                    mainAxisSpacing: 2.4.w,
                    childAspectRatio: 2,
                    mainAxisExtent: 179,
                  ),
                  itemCount:controller.officeList.length,//8, //Get.find<HomeUserController>().halls.length,
                  itemBuilder: (context, index) {
                    final office = controller.officeList[index];
                    controller.name_office=office.name;
                    // controller.id_office=index;

                    return InkWell(
                      onTap: () {
                        print('index....');
                        print(index+1);
                        controller.id_office=index+1;
                        print('controller.id_office......');
                        print(controller.id_office);
                        userCarOfficeDetailsController.fetchOfficeDetails();
                        Get.toNamed(UserCarOfficeDetailsScreen.name);
                      },
                      child:
                      Stack(
                        alignment: Alignment.topLeft,
                        children: [
                          // Add borders around the image
                          // hall.hallImage != null
                          //     ?
                          Container(
                            height: 52.w,
                           // width: 50.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.circular(9)),
                              border: Border.all(
                                color: Colors.black.withOpacity(0.2), // Border color
                                width: 2, // Border width
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.all(Radius.circular(6)),
                              child:
                              Image.network(
                                '${ApiConst.urlImage}/${office.photo}',
                                fit: BoxFit.cover,
                                width: double.infinity,
                                errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image),
                                loadingBuilder: (context, child, progress) {
                                  if (progress == null) return child;
                                  return Center(child: CircularProgressIndicator());
                                },
                              ),
                            ),
                          ),

                          Positioned(
                            bottom: 2.w,
                            left:3.5.w,
                            right: 3.5.w,
                            child: Container(
                              height: 10.w,
                              width: 27.w,
                              decoration: BoxDecoration(
                                color: Colors.white70.withAlpha(90),
                                borderRadius: BorderRadius.all(Radius.circular(9)),
                              ),
                              padding: EdgeInsets.all(8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: TextUtiles(
                                        title: office.name,//"Car office",
                                        fontSize: 14,
                                        colorTextStyle: Colors.black,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                )
              ],
            )
            ;
          }),
        ),
      ),
    );
  }
}
