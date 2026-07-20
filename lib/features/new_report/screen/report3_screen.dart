import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../assets_helper/app_fonts.dart';
import '../../../assets_helper/app_image.dart';
import '../../../common_widgets/custom_button/custom_text_field.dart';
import '../../../common_widgets/title_bar.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../controller/new_report_controller.dart';

class NewReport3Screen extends StatefulWidget {
  const NewReport3Screen({super.key});

  @override
  State<NewReport3Screen> createState() => _NewReport3ScreenState();
}

final NewReportController controller = Get.find<NewReportController>();

class _NewReport3ScreenState extends State<NewReport3Screen> {
  final TextEditingController stolenController = TextEditingController();
  final TextEditingController valueController = TextEditingController();
  final TextEditingController additionalController = TextEditingController();
  final TextEditingController crimeRefController = TextEditingController();

  String policeReport = "No";

  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  @override
  void initState() {
    super.initState();
    stolenController.addListener(() {
      setState(() {});
    });
  }

  /// DATE PICKER
  Future<void> pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  /// TIME PICKER
  Future<void> pickTime() async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );

    if (pickedTime != null) {
      setState(() {
        selectedTime = pickedTime;
      });
    }
  }

  String getFormattedDate() {
    if (selectedDate == null) return "Select Date";
    return DateFormat('dd/MM/yyyy').format(selectedDate!);
  }

  String getFormattedTime() {
    if (selectedTime == null) return "Select Time";
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, selectedTime!.hour, selectedTime!.minute);
    return DateFormat('hh:mm a').format(dt);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// Background
          Image.asset(
            AppImages.appBackground,
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          SafeArea(
            child: Column(
              children: [
                SizedBox(height: 10.h),
                CustomAppBackTitleBar(
                  title: "Report Theft",
                  isBack: true,
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 24.h),

                        /// Progress bar
                        Image.asset(
                          AppImages.progress3Screen,
                          height: 65.h,
                          width: double.infinity,
                        ),

                        SizedBox(height: 32.h),

                        /// Title
                        Text(
                          "Theft Details",
                          style: TextFontStyle.textStyle14w500c242424.copyWith(
                            color: const Color(0xff071431),
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          "Provide information about what happened",
                          style: TextFontStyle.textStyle14w500c242424.copyWith(
                            color: const Color(0xff798090),
                            fontSize: 12.sp,
                          ),
                        ),
                        SizedBox(height: 20.h),

                        /// What was stolen
                        Text(
                          "What was stolen?",
                          style: TextFontStyle.textStyle14w500c242424.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.r),
                            border: Border.all(color: const Color(0xffE5E7EB)),
                          ),
                          child: Column(
                            children: [
                              TextField(
                                controller: stolenController,
                                maxLines: 3,
                                maxLength: 500,
                                decoration: const InputDecoration(
                                  counterText: "",
                                  border: InputBorder.none,
                                  hintText: "e.g, power drill, circular saw, toolbox...",
                                ),
                              ),
                              Align(
                                alignment: Alignment.bottomRight,
                                child: Text(
                                  "${stolenController.text.length}/500",
                                  style: TextStyle(fontSize: 10.sp, color: Colors.grey),
                                ),
                              )
                            ],
                          ),
                        ),

                        SizedBox(height: 20.h),

                        /// Estimated value
                        Text(
                          "Estimated value",
                          style: TextFontStyle.textStyle14w500c242424.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        CustomTextField(
                          hintText: "\$ 0",
                          controller: valueController,
                          keyboardType: TextInputType.phone,
                        ),

                        SizedBox(height: 20.h),

                        /// Date Time Title
                        Text(
                          "When did this happen?",
                          style: TextFontStyle.textStyle14w500c242424.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 10.h),

                        /// DATE + TIME
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: pickDate,
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10.r),
                                    border: Border.all(color: const Color(0xffE5E7EB)),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(getFormattedDate()),
                                      const Icon(Icons.calendar_month, size: 18)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: GestureDetector(
                                onTap: pickTime,
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10.r),
                                    border: Border.all(color: const Color(0xffE5E7EB)),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(getFormattedTime()),
                                      const Icon(Icons.watch_later_outlined, size: 18)
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 20.h),

                        /// Additional info
                        Text(
                          "Additional information",
                          style: TextFontStyle.textStyle14w500c242424.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.r),
                            border: Border.all(color: const Color(0xffE5E7EB)),
                          ),
                          child: TextField(
                            controller: additionalController,
                            maxLines: 3,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "Any other details that might be helpful...",
                            ),
                          ),
                        ),

                        SizedBox(height: 20.h),

                        /// Police report
                        Text(
                          "Have you reported to police",
                          style: TextFontStyle.textStyle14w500c242424.copyWith(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 10.h),

                        Column(
                          children: [
                            RadioListTile(
                              activeColor: const Color(0xff33AF75),
                              value: "Yes",
                              groupValue: policeReport,
                              onChanged: (value) {
                                setState(() {
                                  policeReport = value!;
                                });
                              },
                              title: const Text("Yes"),
                              contentPadding: EdgeInsets.zero,
                            ),
                            RadioListTile(
                              activeColor: const Color(0xff33AF75),
                              value: "No",
                              groupValue: policeReport,
                              onChanged: (value) {
                                setState(() {
                                  policeReport = value!;
                                });
                              },
                              title: const Text("No"),
                              contentPadding: EdgeInsets.zero,
                            ),
                            RadioListTile(
                              activeColor: const Color(0xff33AF75),
                              value: "Planning",
                              groupValue: policeReport,
                              onChanged: (value) {
                                setState(() {
                                  policeReport = value!;
                                });
                              },
                              title: const Text("Planning to"),
                              contentPadding: EdgeInsets.zero,
                            ),
                          ],
                        ),

                        CustomTextField(
                          hintText: "Crime Reference Number",
                          controller: crimeRefController,
                        ),

                        SizedBox(height: 30.h),

                        /// Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Cancel",
                              style: TextFontStyle.textStyle14w500c242424.copyWith(
                                color: const Color(0xff5B6477),
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                // Assign to controller with formatted date & time
                                controller.whatWasStolen.value = stolenController.text;
                                controller.estimatedValue.value = valueController.text;
                                controller.stolenDate.value = selectedDate != null
                                    ? DateFormat('dd/MM/yyyy').format(selectedDate!)
                                    : "";
                                controller.stolenTime.value = selectedTime != null
                                    ? "${selectedTime!.hour.toString().padLeft(2, '0')}:${selectedTime!.minute.toString().padLeft(2, '0')}"
                                    : "";
                                controller.additionalInfo.value = additionalController.text;
                                controller.policeReport.value = policeReport;
                                controller.crimeRef.value = crimeRefController.text;

                                NavigationService.navigateTo(Routes.newReport4Screen);
                              },
                              child: Image.asset(
                                AppImages.nextButton,
                                height: 56.h,
                                width: 132.w,
                              ),
                            )
                          ],
                        ),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}