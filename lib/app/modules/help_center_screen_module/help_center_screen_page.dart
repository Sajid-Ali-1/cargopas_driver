import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:sizer/sizer.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../helper_widgets/appbar_helper.dart';
import '../../helper_widgets/text_widget.dart';
import '../../theme/app_colors.dart';
import 'help_center_screen_controller.dart';
import '../../helper_widgets/safe_area_wrapper.dart';

class HelpCenterScreenPage extends GetView<HelpCenterScreenController> {
  final HelpCenterScreenController helpCenterScreenController =
      Get.find<HelpCenterScreenController>();

  HelpCenterScreenPage({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: helpCenterScreenController,
        builder: (_) {
          return ScreenSafeArea(
              appBar: customAppBar(
                  color: Colors.black,
                  title: "Help Center",
                  weight: FontWeight.w600,
                  onTap: () {
                    Get.back();
                  }),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 2.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: TextWidget(
                          text: "Contact",
                          size: 14.sp,
                          bold: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      /*SizedBox(height: 2.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Container(
                          height: 8.h,
                          width: double.infinity,
                          decoration: BoxDecoration(
                              color: primaryBlueColor.withOpacity(0.1),
                             borderRadius: BorderRadius.circular(2.h)
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 2.w),
                              CircleAvatar(
                                radius: 2.6.h,
                                backgroundColor: primaryBlueColor,
                                child: SvgPicture.asset('assets/images/contact_phone.svg'),
                              ),
                              SizedBox(width: 4 .w),
                              TextWidget(
                                text: "+1234567890",
                                size: 12.sp,
                                bold: FontWeight.w400,
                                color: primaryBlueColor,
                              ),
                            ],
                          ),
                        ),
                      ),*/
                      SizedBox(height: 2.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: GestureDetector(
                          onTap: () async {
                            await launchUrl(
                                Uri.parse('mailto:support@cargopas.com'));
                          },
                          child: Container(
                            height: 8.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                color: orangeLabelColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(2.h)),
                            child: Row(
                              children: [
                                SizedBox(width: 2.w),
                                CircleAvatar(
                                  radius: 2.6.h,
                                  backgroundColor: orangeLabelColor,
                                  child: SvgPicture.asset(
                                      'assets/images/contact_mail.svg'),
                                ),
                                SizedBox(width: 4.w),
                                TextWidget(
                                  text: "support@cargopas.com",
                                  size: 12.sp,
                                  bold: FontWeight.w400,
                                  color: orangeLabelColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: TextWidget(
                          text: "FAQs",
                          size: 14.sp,
                          bold: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      helpCenterScreenController.getFaqsResponse.body == null
                          ? Shimmer.fromColors(
                              baseColor: Colors.grey.shade400.withOpacity(0.5),
                              highlightColor: Colors.grey.shade100,
                              child: ListView.builder(
                                itemCount: 10,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context, int index) {
                                  return GestureDetector(
                                    onTap: () {
                                      helpCenterScreenController
                                              .expanded[index] =
                                          !helpCenterScreenController
                                              .expanded[index];
                                      helpCenterScreenController.update();
                                    },
                                    child: Container(
                                      color: outlineColor.withOpacity(0.1),
                                      margin: EdgeInsets.only(bottom: 1.h),
                                      padding: EdgeInsets.all(2.h),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                height: 2.h,
                                                width: 60.w,
                                                color: Colors.white,
                                              ),
                                              Padding(
                                                padding:
                                                    EdgeInsets.only(left: 10.w),
                                                child: SvgPicture.asset(
                                                    helpCenterScreenController
                                                            .expanded[index]
                                                        ? 'assets/images/substract_faq.svg'
                                                        : 'assets/images/plus_faq.svg'),
                                              )
                                            ],
                                          ),
                                          helpCenterScreenController
                                                  .expanded[index]
                                              ? Padding(
                                                  padding:
                                                      EdgeInsets.only(top: 2.h),
                                                  child: TextWidget(
                                                    text:
                                                        helpCenterScreenController
                                                                .getFaqsResponse
                                                                .body?[index]
                                                                .answer ??
                                                            "",
                                                    size: 10.sp,
                                                    bold: FontWeight.w400,
                                                    color: subTextColor,
                                                  ),
                                                )
                                              : const SizedBox.shrink()
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            )
                          : ListView.builder(
                              itemCount: helpCenterScreenController
                                      .getFaqsResponse.body?.length ??
                                  0,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (BuildContext context, int index) {
                                return GestureDetector(
                                  onTap: () {
                                    helpCenterScreenController.expanded[index] =
                                        !helpCenterScreenController
                                            .expanded[index];
                                    helpCenterScreenController.update();
                                  },
                                  child: Container(
                                    color: outlineColor.withOpacity(0.1),
                                    margin: EdgeInsets.only(bottom: 1.h),
                                    padding: EdgeInsets.all(2.h),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Flexible(
                                              child: TextWidget(
                                                text: helpCenterScreenController
                                                        .getFaqsResponse
                                                        .body?[index]
                                                        .question ??
                                                    "",
                                                size: 12.sp,
                                                bold: FontWeight.w400,
                                                color: blackColor,
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(left: 10.w),
                                              child: SvgPicture.asset(
                                                  helpCenterScreenController
                                                          .expanded[index]
                                                      ? 'assets/images/substract_faq.svg'
                                                      : 'assets/images/plus_faq.svg'),
                                            )
                                          ],
                                        ),
                                        helpCenterScreenController
                                                .expanded[index]
                                            ? Padding(
                                                padding:
                                                    EdgeInsets.only(top: 2.h),
                                                child: TextWidget(
                                                  text:
                                                      helpCenterScreenController
                                                              .getFaqsResponse
                                                              .body?[index]
                                                              .answer ??
                                                          "",
                                                  size: 10.sp,
                                                  bold: FontWeight.w400,
                                                  color: subTextColor,
                                                ),
                                              )
                                            : const SizedBox.shrink()
                                      ],
                                    ),
                                  ),
                                );
                              },
                            )
                    ]),
              ));
        });
  }
}
