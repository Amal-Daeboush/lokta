import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:lokta/data/model/brand_model.dart';
import '../../../core/constant/app_colors.dart';
import '../../../core/constant/styles.dart';

class DropDownBrand extends StatelessWidget {
  final List<Brand> brands;
  final Brand? selectedBrand;
  final void Function(Brand?)? onChanged;

  const DropDownBrand({
    super.key,
    required this.brands,
    required this.selectedBrand,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    // Check if brands list is empty
    if (brands.isEmpty) {
      return Text('لا توجد علامات تجارية متوفرة لها '); // Handle empty case
    }

    // Validate selectedBrand
    final validSelectedBrand =
        brands.contains(selectedBrand) ? selectedBrand : brands.first;

    return DropdownButton2<Brand>(
      value: validSelectedBrand,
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
      items:
          brands.map((brand) {
            return DropdownMenuItem<Brand>(
              value: brand,
              child: Text(
                brand.name,
                style: Styles.style4.copyWith(color: AppColors.black),
              ),
            );
          }).toList(),
      onChanged: onChanged,
      selectedItemBuilder: (BuildContext context) {
        return brands.map((brand) {
          return Text(
            brand.name,
            style: Styles.style4.copyWith(color: AppColors.black),
          );
        }).toList();
      },
    );
  }
}
