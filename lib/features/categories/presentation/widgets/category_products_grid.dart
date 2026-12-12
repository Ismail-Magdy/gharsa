import "package:flutter/cupertino.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/extensions/navigation_extension.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/widgets/product_card.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

class CategoryProductsGrid extends StatelessWidget {
  const CategoryProductsGrid({
    super.key,
    this.scrollController,
    required this.products,
    required this.favoriteIds,
    required this.isLoadingMore,
    this.onFavoriteTap,
  });

  final ScrollController? scrollController;
  final List<ProductEntity> products;
  final Set<int> favoriteIds;
  final bool isLoadingMore;
  final ValueChanged<int>? onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      controller: scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: .symmetric(horizontal: 16.w, vertical: 12.h),
          sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: 0.78,
            ),
            delegate: SliverChildBuilderDelegate((context, index) {
              final product = products[index];
              return ProductCard(
                product: product,
                isFavorite: favoriteIds.contains(product.id),
                onTap: () => context.pushNamed(
                  Routes.productDetailsScreen,
                  arguments: product.id,
                ),
                onFavoriteTap: () => onFavoriteTap?.call(product.id),
              );
            }, childCount: products.length),
          ),
        ),
        if (isLoadingMore)
          SliverToBoxAdapter(
            child: Padding(
              padding: .symmetric(vertical: 16.h),
              child: const Center(child: CupertinoActivityIndicator()),
            ),
          )
        else
          SliverToBoxAdapter(child: verticalSpace(12)),
      ],
    );
  }
}
