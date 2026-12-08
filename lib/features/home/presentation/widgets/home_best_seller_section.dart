import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/product_card.dart";

class HomeBestSellerSection extends StatelessWidget {
  const HomeBestSellerSection({
    super.key,
    required this.products,
    required this.favoriteIds,
    this.onFavoriteTap,
    this.onProductTap,
  });

  final List<ProductEntity> products;
  final Set<int> favoriteIds;
  final ValueChanged<int>? onFavoriteTap;
  final ValueChanged<ProductEntity>? onProductTap;

  @override
  Widget build(BuildContext context) {
    final visibleProducts = products.take(4).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "الأكثر مبيعاً",
              style: TextStyle(
                fontFamily: AppFonts.cairo,
                fontSize: 16.sp,
                fontWeight: FontWeightHelper.bold,
                color: AppColors.black,
              ),
            ),
            GestureDetector(
              onTap: () =>
                  Navigator.of(context).pushNamed(Routes.bestSellerScreen),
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
        if (visibleProducts.isEmpty)
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 24.h),
              child: Text(
                "لا توجد منتجات متاحة حالياً",
                style: TextStyle(
                  fontFamily: AppFonts.cairo,
                  fontSize: 14.sp,
                  color: AppColors.grey,
                ),
              ),
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: visibleProducts.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: 0.78,
            ),
            itemBuilder: (context, index) {
              final product = visibleProducts[index];
              return ProductCard(
                product: product,
                isFavorite: favoriteIds.contains(product.id),
                onTap: () => onProductTap?.call(product),
                onFavoriteTap: () => onFavoriteTap?.call(product.id),
              );
            },
          ),
      ],
    );
  }
}
