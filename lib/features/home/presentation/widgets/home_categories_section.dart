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
      crossAxisAlignment: .start,
      children: [
        Row(
          mainAxisAlignment: .spaceBetween,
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
              child: Text(
                "عرض الكل",
                style: TextStyle(
                  fontFamily: AppFonts.cairo,
                  fontSize: 13.sp,
                  fontWeight: FontWeightHelper.medium,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
          ],
        ),
        verticalSpace(25),
        if (categories.length <= 4)
          Padding(
            padding: .symmetric(horizontal: 10.w),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: categories.map(_buildCategoryItem).toList(),
            ),
          )
        else
          SizedBox(
            height: 82.h,
            child: ListView.separated(
              scrollDirection: .horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, _) => horizontalSpace(32),
              itemBuilder: (context, index) =>
                  _buildCategoryItem(categories[index]),
            ),
          ),
      ],
    );
  }

  Widget _buildCategoryItem(CategoryEntity category) {
    return GestureDetector(
      onTap: () => onCategoryTap?.call(category),
      child: Column(
        mainAxisSize: .min,
        children: [
          SizedBox(
            width: 44.w,
            height: 44.h,
            child: SvgPicture.asset(_iconForCategory(category.id)),
          ),
          verticalSpace(5),
          Text(
            category.name,
            style: TextStyle(
              fontFamily: AppFonts.cairo,
              fontSize: 13.sp,
              fontWeight: FontWeightHelper.medium,
              color: AppColors.darkGrey,
            ),
          ),
        ],
      ),
    );
  }
}
