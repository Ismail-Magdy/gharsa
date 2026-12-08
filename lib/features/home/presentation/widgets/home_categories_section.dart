import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_svg/flutter_svg.dart";
import "package:gharsa/core/helpers/constants/app_assets.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/features/home/domain/entities/category_entity.dart";

class HomeCategoriesSection extends StatelessWidget {
  const HomeCategoriesSection({
    super.key,
    required this.categories,
    this.onViewAllTap,
    this.onCategoryTap,
  });

  final List<CategoryEntity> categories;
  final VoidCallback? onViewAllTap;
  final ValueChanged<CategoryEntity>? onCategoryTap;

  String _iconForCategory(int id) {
    return switch (id) {
      4 => AppAssets.fruitsCategoryIcon,
      7 => AppAssets.vegetablesCategoryIcon,
      8 => AppAssets.seedsCategoryIcon,
      9 => AppAssets.legumesCategoryIcon,
      _ => AppAssets.fruitsCategoryIcon,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "الأقسام",
              style: TextStyle(
                fontFamily: AppFonts.cairo,
                fontSize: 16.sp,
                fontWeight: FontWeightHelper.bold,
                color: AppColors.black,
              ),
            ),
            GestureDetector(
              onTap: onViewAllTap,
              child: Row(
                children: [
                  Text(
                    "عرض الكل",
                    style: TextStyle(
                      fontFamily: AppFonts.cairo,
                      fontSize: 12.sp,
                      fontWeight: FontWeightHelper.medium,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  horizontalSpace(4),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 12.sp,
                    color: AppColors.primaryColor,
                  ),
                ],
              ),
            ),
          ],
        ),
        verticalSpace(14),
        SizedBox(
          height: 82.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, _) => horizontalSpace(20),
            itemBuilder: (context, index) {
              final category = categories[index];
              return GestureDetector(
                onTap: () => onCategoryTap?.call(category),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 52.w,
                      height: 52.w,
                      padding: EdgeInsets.all(10.w),
                      decoration: BoxDecoration(
                        color: AppColors.lightGrey,
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                      child: SvgPicture.asset(_iconForCategory(category.id)),
                    ),
                    verticalSpace(6),
                    Text(
                      category.name,
                      style: TextStyle(
                        fontFamily: AppFonts.cairo,
                        fontSize: 12.sp,
                        fontWeight: FontWeightHelper.medium,
                        color: AppColors.darkGrey,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
