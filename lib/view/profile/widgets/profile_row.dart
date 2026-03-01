import 'package:flutter/material.dart';
import 'package:lokta/core/constant/styles.dart';

class ProfileRow extends StatelessWidget {
  final String title;
  final void Function()? onPressed;

  const ProfileRow({super.key, required this.title, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Styles.style1.copyWith(fontWeight: FontWeight.w500)),
        IconButton(onPressed: onPressed, icon: Icon(Icons.arrow_forward_ios)),
      ],
    );
  }
}
