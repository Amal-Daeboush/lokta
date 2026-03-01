import 'package:flutter/material.dart';
import '../../../../core/constant/app_colors.dart';
import '../../../../core/constant/styles.dart';

class CustomTextFormField extends StatelessWidget {
  final String hintText;
  final String? labelText;
  final Icon? prefixIcon;
  final Color? color;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final void Function(String)? onChanged;
  final String? Function(String?)?
      validator; // ملاحظة: هنا يجب أن تكون String? Function(String?) لجعلها متوافقة
  final int? maxLength;
  final bool obscureText;
  final bool isPassWord;
  final Icon? icon;
  final void Function()? onTapobscure;

  const CustomTextFormField({
    super.key,
    required this.hintText,
    this.color,
    this.prefixIcon,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.onChanged,
    this.maxLength,
    required this.obscureText,
    required this.isPassWord,
    this.icon,
    this.onTapobscure,
    this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: TextFormField(
        validator: validator ??
            (value) {
              if (value == null || value.isEmpty) {
                return 'من فضلك املىء الحقل';
              }
              return null;
            },
        controller: controller,
        maxLines:maxLength ,
        keyboardType: keyboardType,
        obscureText: obscureText,
        onChanged: onChanged,
       
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: Styles.style4.copyWith(color: AppColors.black),
          prefixIcon: prefixIcon,
          suffix: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: isPassWord
                ? InkWell(
                     focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
                  onTap: onTapobscure, child: icon!)
                :const SizedBox(),
          ),
          hintText: hintText,
          fillColor: AppColors.lightGrey2,
          filled: true,
          hintStyle: Styles.style12.copyWith(color: AppColors.lightGrey),
          contentPadding: const EdgeInsets.symmetric(
              vertical: 3, horizontal: 15), // التحكم في المساحة الداخلية
          enabledBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: AppColors.lightGrey2),
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(
              color: AppColors.primaryColorBold,
            ),
          ),
          errorBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(
              color: AppColors.red,
            ),
          ),
          border: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: AppColors.lightGrey2),
          ),
          errorMaxLines: 2,
        ),
      ),
    );
  }
}
