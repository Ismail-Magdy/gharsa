import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/extensions/navigation_extension.dart";
import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/widgets/custom_app_bar.dart";
import "package:gharsa/core/widgets/error_screen.dart";
import "package:gharsa/features/categories/domain/entities/category_item_entity.dart";
import "package:gharsa/features/categories/presentation/cubit/categories_cubit.dart";
import "package:gharsa/features/categories/presentation/cubit/categories_state.dart";
import "package:gharsa/features/categories/presentation/screens/category_products_screen.dart";
import "package:gharsa/features/categories/presentation/widgets/categories_list.dart";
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
              child: CategoriesList(categories: _skeletonCategories),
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
                      child: CategoriesList(
                        categories: categories,
                        onCategoryTap: (category) {
                          context.pushNamed(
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

// 149
