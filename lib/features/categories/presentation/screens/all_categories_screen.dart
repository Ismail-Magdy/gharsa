import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:flutter_svg/flutter_svg.dart";
import "package:gharsa/core/helpers/constants/app_assets.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/custom_app_bar.dart";
import "package:gharsa/core/widgets/error_screen.dart";
import "package:gharsa/features/categories/domain/entities/category_item_entity.dart";
import "package:gharsa/features/categories/presentation/cubit/categories_cubit.dart";
import "package:gharsa/features/categories/presentation/cubit/categories_state.dart";
import "package:gharsa/features/categories/presentation/screens/category_products_screen.dart";
import "package:skeletonizer/skeletonizer.dart";

class AllCategoriesScreen extends StatelessWidget {
  const AllCategoriesScreen({super.key});

  static const List<CategoryItemEntity> _skeletonCategories = [
    CategoryItemEntity(id: 4, name: "فواكة"),
    CategoryItemEntity(id: 7, name: "خضار"),
    CategoryItemEntity(id: 8, name: "بذور"),
    CategoryItemEntity(id: 9, name: "بقوليات"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(text: "جميع الأقسام", color: AppColors.black),
      body: BlocBuilder<CategoriesCubit, CategoriesState>(
        builder: (context, state) {
          return switch (state) {
            CategoriesError() => ErrorScreen(
              onRetry: () => context.read<CategoriesCubit>().getCategories(),
            ),
            CategoriesInitial() || CategoriesLoading() => const Skeletonizer(
              enabled: true,
              child: _CategoriesList(categories: _skeletonCategories),
            ),
            CategoriesSuccess(:final categories) =>
              categories.isEmpty
                  ? Center(
                      child: Text(
                        "لا توجد أقسام متاحة حالياً",
                        style: TextStyle(
                          fontFamily: AppFonts.cairo,
                          fontSize: 15.sp,
                          color: AppColors.grey,
                        ),
                      ),
                    )
                  : RefreshIndicator(
                      color: AppColors.primaryColor,
                      onRefresh: () =>
                          context.read<CategoriesCubit>().getCategories(),
                      child: _CategoriesList(
                        categories: categories,
                        onCategoryTap: (category) {
                          Navigator.of(context).pushNamed(
                            Routes.categoryProductsScreen,
                            arguments: CategoryProductsArgs(
                              categoryId: category.id,
                              categoryName: category.name,
                            ),
                          );
                        },
                      ),
                    ),
          };
        },
      ),
    );
  }
}

class _CategoriesList extends StatelessWidget {
  const _CategoriesList({required this.categories, this.onCategoryTap});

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
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      itemCount: categories.length,
      separatorBuilder: (_, _) =>
          Divider(height: 1.h, color: AppColors.lightGrey),
      itemBuilder: (context, index) {
        final category = categories[index];
        return InkWell(
          onTap: () => onCategoryTap?.call(category),
          borderRadius: BorderRadius.circular(12.r),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 14.h),
            child: Row(
              children: [
                Container(
                  width: 48.w,
                  height: 48.h,
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    color: AppColors.lightGrey,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: SvgPicture.asset(_iconForCategory(category.id)),
                ),
                horizontalSpace(16),
                Expanded(
                  child: Text(
                    category.name,
                    style: TextStyle(
                      fontFamily: AppFonts.cairo,
                      fontSize: 15.sp,
                      fontWeight: FontWeightHelper.medium,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
                Icon(
                  CupertinoIcons.chevron_left,
                  size: 14.sp,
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
