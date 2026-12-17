import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/extensions/navigation_extension.dart";
import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/widgets/product_card.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

class FavoritesGrid extends StatelessWidget {
  const FavoritesGrid({super.key, required this.products});

  final List<ProductEntity> products;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: .fromLTRB(16.w, 12.h, 16.w, 100.h),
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
