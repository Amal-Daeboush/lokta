import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:lokta/data/model/currency_model.dart';
import '../../../core/constant/app_colors.dart';
import '../../../core/constant/styles.dart';

class CuerrencyDropDown extends StatelessWidget {
  final CurrencyModel? selectedcuerrency;
  final void Function(CurrencyModel?)? onChanged;

  const CuerrencyDropDown({
    super.key,
    required this.selectedcuerrency,
    required this.onChanged,
  });

  static final List<CurrencyModel> cuerrencies = [
    CurrencyModel(name: 'ليرة سورية', type: 'sy'),
    CurrencyModel(name: ' دولار اميركي', type: 'us'),
  ];

  @override
  Widget build(BuildContext context) {
    return DropdownButton2<CurrencyModel>(
      value: selectedcuerrency,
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
          cuerrencies.map((cuerrency) {
            return DropdownMenuItem<CurrencyModel>(
              value: cuerrency,
              child: Text(
                cuerrency.name,
                style: Styles.style4.copyWith(color: AppColors.black),
              ),
            );
          }).toList(),
      onChanged: onChanged,
      selectedItemBuilder: (_) {
        return cuerrencies.map((cuerrency) {
          return Text(
            cuerrency.name,
            style: Styles.style4.copyWith(color: AppColors.black),
          );
        }).toList();
      },
    );
  }
}
