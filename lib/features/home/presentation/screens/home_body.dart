import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/extensions/navigation_extension.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/features/categories/presentation/screens/category_products_screen.dart";
import "package:gharsa/features/home/domain/entities/category_entity.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/features/home/presentation/widgets/home_best_seller_section.dart";
import "package:gharsa/features/home/presentation/widgets/home_categories_section.dart";
import "package:gharsa/features/home/presentation/widgets/home_header.dart";
import "package:gharsa/features/home/presentation/widgets/home_promo_banner.dart";
import "package:gharsa/features/home/presentation/widgets/home_search_bar.dart";

class HomeBody extends StatelessWidget {
  const HomeBody({
    super.key,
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
      padding: .symmetric(horizontal: 16.w, vertical: 12.h),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          const HomeHeader(),
          verticalSpace(16),
          const HomePromoBanner(),
          verticalSpace(16),
          HomeSearchBar(
            onSearchTap: () => context.pushNamed(Routes.searchScreen),
            onNotificationTap: () =>
                context.pushNamed(Routes.notificationsScreen),
            onFilterTap: () => context
                .findRootAncestorStateOfType<ScaffoldState>()
                ?.openDrawer(),
          ),
          verticalSpace(20),
          HomeCategoriesSection(
            categories: categories,
            onViewAllTap: () => context.pushNamed(Routes.allCategoriesScreen),
            onCategoryTap: (category) => context.pushNamed(
              Routes.categoryProductsScreen,
              arguments: CategoryProductsArgs(
                categoryId: category.id,
                categoryName: category.name,
              ),
            ),
          ),
          verticalSpace(20),
          HomeBestSellerSection(
            products: products,
            favoriteIds: favoriteIds,
            onFavoriteTap: onFavoriteTap,
            onProductTap: (product) => context.pushNamed(
              Routes.productDetailsScreen,
              arguments: product.id,
            ),
          ),
          verticalSpace(100),
        ],
      ),
    );
  }
}
