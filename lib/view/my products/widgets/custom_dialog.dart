import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lokta/core/constant/app_colors.dart';
import 'package:lokta/core/constant/styles.dart';
import 'package:lokta/view/my%20products/controller/add_product_controller.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AddProductController>();
    final inputs = controller.selectpayment?.paymentwayInput ?? [];

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'يرجى إدخال بيانات الدفع',
                textAlign: TextAlign.center,
                style: Styles.style1.copyWith(
                  color: AppColors.primaryColorBold,
                ),
              ),
              const SizedBox(height: 20),

              ...inputs.map((input) {
                final label = input.name;
                String type = input.type;

                if (type == '2') {
                  // صورة
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 10),
                      Obx(
                        () =>
                            controller.imageInputs[label] != null
                                ? ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.file(
                                    controller.imageInputs[label]!,
                                    width: 120,
                                    height: 120,
                                    fit: BoxFit.cover,
                                  ),
                                )
                                : const Text('لم يتم اختيار صورة'),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        icon: const Icon(Icons.image),
                        label: const Text('اختيار صورة'),
                        onPressed: () => controller.dialogimage_paynent(label),
                      ),
                      const SizedBox(height: 20),
                    ],
                  );
                } else {
                  final isNumber = type == '1';
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      TextFormField(
                        keyboardType:
                            isNumber
                                ? TextInputType.number
                                : TextInputType.text,
                        controller: controller.controllers[label],
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 14,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: AppColors.primaryColorBold,
                            ),
                          ),
                          hintText: isNumber ? 'أدخل الرقم' : 'أدخل النص',
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  );
                }
              }).toList(),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Get.back(),
                    child: Text(
                      'إلغاء',
                      style: Styles.style4.copyWith(color: AppColors.black),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.check),
                    label: Text(
                      'تأكيد',
                      style: Styles.style4.copyWith(
                        color: AppColors.whiteColor,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColorBold,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      bool allFieldsValid = true;

                      for (var input in inputs) {
                        final label = input.name;
                        final type = input.type;

                        if (type == '0' || type == '1') {
                          final value = controller.controllers[label]?.text;
                          if (value == null || value.trim().isEmpty) {
                            allFieldsValid = false;
                            Get.snackbar('خطأ', 'يرجى إدخال $label');
                          }
                        } else if (type == '2') {
                          final file = controller.imageInputs[label];
                          if (file == null) {
                            allFieldsValid = false;
                            Get.snackbar('خطأ', 'يرجى تحميل صورة لـ $label');
                          }
                        }
                      }

                      if (allFieldsValid) {
                        Get.back();
                      }
                    },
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
