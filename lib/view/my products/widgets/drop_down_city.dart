import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import '../../../core/constant/app_colors.dart';
import '../../../core/constant/styles.dart';

class DropDownCity extends StatelessWidget {
  final String? selectedCity;
  final void Function(String?)? onChanged;

  const DropDownCity({
    super.key,
    required this.selectedCity,
    required this.onChanged,
  });

  static final List<String> syrianGovernorates = [
    'دمشق',
    'ريف دمشق',
    'حمص',
    'حماة',
    'اللاذقية',
    'طرطوس',
    'حلب',
    'إدلب',
    'درعا',
    'السويداء',
    'القنيطرة',
    'دير الزور',
    'الرقة',
    'الحسكة',
  ];

  @override
  Widget build(BuildContext context) {
    return DropdownButton2<String>(
      value: selectedCity,
      isExpanded: true,
      underline: SizedBox(),
      iconStyleData: const IconStyleData(
        
        icon: Icon(Icons.arrow_drop_down, color: AppColors.primaryColorBold),
      ),
      dropdownStyleData: DropdownStyleData(
      
        offset: const Offset(0, 10),
        maxHeight: 250,
        width: 220,
        decoration: BoxDecoration(
          color: AppColors.backgroundColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.primaryColorBold),
        ),
      ),
      items: syrianGovernorates.map((city) {
        return DropdownMenuItem<String>(
          value: city,
          child: Text(
            city,
            style: Styles.style4.copyWith(color: AppColors.black),
          ),
        );
      }).toList(),
      onChanged: onChanged,
      selectedItemBuilder: (_) {
        return syrianGovernorates.map((city) {
          return Text(
            city,
            style: Styles.style4.copyWith(color: AppColors.black),
          );
        }).toList();
      },
    );
  }
}
