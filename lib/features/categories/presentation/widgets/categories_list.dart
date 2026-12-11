import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_svg/svg.dart";
import "package:gharsa/core/helpers/constants/app_assets.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/features/categories/domain/entities/category_item_entity.dart";

class CategoriesList extends StatelessWidget {
  const CategoriesList({
    super.key,
    required this.categories,
    this.onCategoryTap,
  });

  final List<CategoryItemEntity> categories;
  final ValueChanged<CategoryItemEntity>? onCategoryTap;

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
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: .symmetric(horizontal: 20.w, vertical: 16.h),
      itemCount: categories.length,
      separatorBuilder: (_, _) =>
          Divider(height: 1.h, color: AppColors.lightGrey),
      itemBuilder: (context, index) {
        final category = categories[index];
        return InkWell(
          onTap: () => onCategoryTap?.call(category),
          borderRadius: .circular(12.r),
          child: Padding(
            padding: .symmetric(vertical: 14.h),
            child: Row(
              children: [
                Container(
                  width: 48.w,
                  height: 48.h,
                  padding: .all(10.w),
                  decoration: BoxDecoration(
                    color: AppColors.lightGrey,
                    borderRadius: .circular(12.r),
                  ),
                  child: SvgPicture.asset(_iconForCategory(category.id)),
                ),
                horizontalSpace(16),
                Expanded(
                  child: Text(
                    category.name,
                    style: TextStyle(
                      fontFamily: AppFonts.cairo,
                      fontSize: 18.sp,
                      fontWeight: FontWeightHelper.medium,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
                Icon(
                  CupertinoIcons.chevron_left,
                  size: 17.sp,
                  color: AppColors.grey,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
