import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/extensions/navigation_extension.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/custom_app_bar_with_no_leading.dart";
import "package:gharsa/core/widgets/error_screen.dart";
import "package:gharsa/core/widgets/product_card.dart";
import "package:gharsa/features/favorites/presentation/cubit/favorites_cubit.dart";
import "package:gharsa/features/favorites/presentation/cubit/favorites_state.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:skeletonizer/skeletonizer.dart";

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  static const List<ProductEntity> _skeletonFavorites = [
    ProductEntity(
      id: 1,
      name: "كرز أحمر طازج",
      discount: 0,
      description: "",
      categoryName: "فواكة",
      categoryId: 4,
      price: 65.0,
      quantity: 10,
      imageCover: "",
      isActive: true,
      orderedDate: "",
      harvestDate: "",
      traderName: "",
    ),
    ProductEntity(
      id: 2,
      name: "موز أحمر طازج",
      discount: 0,
      description: "",
      categoryName: "فواكة",
      categoryId: 4,
      price: 236.0,
      quantity: 10,
      imageCover: "",
      isActive: true,
      orderedDate: "",
      harvestDate: "",
      traderName: "",
    ),
    ProductEntity(
      id: 3,
      name: "رمان بلدي",
      discount: 0,
      description: "",
      categoryName: "فواكة",
      categoryId: 4,
      price: 29.0,
      quantity: 10,
      imageCover: "",
      isActive: true,
      orderedDate: "",
      harvestDate: "",
      traderName: "",
    ),
    ProductEntity(
      id: 4,
      name: "طماطم طازجة",
      discount: 0,
      description: "",
      categoryName: "خضار",
      categoryId: 7,
      price: 12.0,
      quantity: 10,
      imageCover: "",
      isActive: true,
      orderedDate: "",
      harvestDate: "",
      traderName: "",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBarWithNoLeading(text: "المفضلة"),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          return switch (state) {
            FavoritesError() => ErrorScreen(
              onRetry: () => context.read<FavoritesCubit>().loadFavorites(),
            ),
            FavoritesInitial() || FavoritesLoading() => const Skeletonizer(
              enabled: true,
              child: _FavoritesGrid(products: _skeletonFavorites),
            ),
            FavoritesLoaded(:final favorites) =>
              favorites.isEmpty
                  ? Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 88.w,
                              height: 88.w,
                              decoration: const BoxDecoration(
                                color: AppColors.productCardBg,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                CupertinoIcons.heart_slash,
                                size: 42.sp,
                                color: AppColors.primaryColor,
                              ),
                            ),
                            verticalSpace(20),
                            Text(
                              "لا توجد منتجات في المفضلة حالياً",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: AppFonts.cairo,
                                fontSize: 16.sp,
                                fontWeight: FontWeightHelper.bold,
                                color: AppColors.darkGrey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : _FavoritesGrid(products: favorites),
          };
        },
      ),
    );
  }
}

class _FavoritesGrid extends StatelessWidget {
  const _FavoritesGrid({required this.products});

  final List<ProductEntity> products;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 100.h),
      itemCount: products.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
        childAspectRatio: 0.78,
      ),
      itemBuilder: (context, index) {
        final product = products[index];
        return ProductCard(
          product: product,
          onTap: () => context.pushNamed(
            Routes.productDetailsScreen,
            arguments: product.id,
          ),
        );
      },
    );
  }
}
