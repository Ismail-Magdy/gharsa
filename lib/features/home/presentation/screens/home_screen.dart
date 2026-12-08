import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/widgets/error_screen.dart";
import "package:gharsa/features/home/domain/entities/category_entity.dart";
import "package:gharsa/features/home/presentation/cubit/home_cubit.dart";
import "package:gharsa/features/home/presentation/cubit/home_state.dart";
import "package:gharsa/features/home/presentation/widgets/home_best_seller_section.dart";
import "package:gharsa/features/home/presentation/widgets/home_categories_section.dart";
import "package:gharsa/features/home/presentation/widgets/home_header.dart";
import "package:gharsa/features/home/presentation/widgets/home_promo_banner.dart";
import "package:gharsa/features/home/presentation/widgets/home_search_bar.dart";
import "package:skeletonizer/skeletonizer.dart";

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<CategoryEntity> _skeletonCategories = [
    CategoryEntity(id: 4, name: "فواكة"),
    CategoryEntity(id: 7, name: "خضار"),
    CategoryEntity(id: 8, name: "بذور"),
    CategoryEntity(id: 9, name: "بقوليات"),
  ];

  static const List<ProductEntity> _skeletonProducts = [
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
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return switch (state) {
              HomeError() => ErrorScreen(
                onRetry: () => context.read<HomeCubit>().loadHomeData(),
              ),
              HomeInitial() || HomeLoading() => Skeletonizer(
                enabled: true,
                child: _HomeBody(
                  categories: _skeletonCategories,
                  products: _skeletonProducts,
                  favoriteIds: const {},
                ),
              ),
              HomeSuccess(
                :final categories,
                :final products,
                :final favoriteIds,
              ) =>
                RefreshIndicator(
                  color: AppColors.primaryColor,
                  onRefresh: () => context.read<HomeCubit>().loadHomeData(),
                  child: _HomeBody(
                    categories: categories,
                    products: products,
                    favoriteIds: favoriteIds,
                    onFavoriteTap: (id) =>
                        context.read<HomeCubit>().toggleFavorite(id),
                  ),
                ),
            };
          },
        ),
      ),
    );
  }
}

class _HomeBody extends StatelessWidget {
  const _HomeBody({
    required this.categories,
    required this.products,
    required this.favoriteIds,
    this.onFavoriteTap,
  });

  final List<CategoryEntity> categories;
  final List<ProductEntity> products;
  final Set<int> favoriteIds;
  final ValueChanged<int>? onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HomeHeader(),
          verticalSpace(16),
          const HomePromoBanner(),
          verticalSpace(16),
          const HomeSearchBar(),
          verticalSpace(20),
          HomeCategoriesSection(categories: categories),
          verticalSpace(20),
          HomeBestSellerSection(
            products: products,
            favoriteIds: favoriteIds,
            onFavoriteTap: onFavoriteTap,
          ),
          verticalSpace(16),
        ],
      ),
    );
  }
}
