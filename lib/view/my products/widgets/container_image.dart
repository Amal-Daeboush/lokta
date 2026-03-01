import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:lokta/core/constant/app_colors.dart';

class ContainerImage extends StatelessWidget {
  final File? selectedImage1;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  const ContainerImage({
    super.key,
    required this.selectedImage1,
    required this.onTap,
   required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: 100.w,
            height: 100.h,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(12),
              image: selectedImage1 != null
                  ? DecorationImage(
                image: FileImage(selectedImage1!),
                fit: BoxFit.cover,
              )
                  : null,
            ),
            child: selectedImage1 == null
                ? const Center(child: Icon(Iconsax.gallery_export))
                : null,
          ),
          if (selectedImage1 != null && onDelete != null)
            Positioned(
              top: 0,
              right: 0,
              child: GestureDetector(
                onTap: onDelete,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.black54,
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(4),
                  child: const Icon(Icons.close, color: Colors.white, size: 16),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
