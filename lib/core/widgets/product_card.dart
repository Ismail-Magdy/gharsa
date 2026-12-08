import "package:cached_network_image/cached_network_image.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    this.isFavorite = false,
    this.onTap,
    this.onFavoriteTap,
  });

  final ProductEntity product;
  final bool isFavorite;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.productCardBg,
          borderRadius: .circular(14.r),
        ),
        clipBehavior: .antiAlias,
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: .vertical(top: .circular(14.r)),
                child: product.imageCover.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: product.imageCover,
                        fit: .cover,
                        placeholder: (_, _) =>
                            const Center(child: CupertinoActivityIndicator()),
                        errorWidget: (_, _, _) => Container(
                          color: AppColors.lightGrey,
                          child: Icon(
                            Icons.image_not_supported_outlined,
                            color: AppColors.grey,
                            size: 28.sp,
                          ),
                        ),
                      )
                    : Container(
                        color: AppColors.lightGrey,
                        child: Icon(
                          Icons.eco_outlined,
                          color: AppColors.primaryColor,
                          size: 32.sp,
                        ),
                      ),
              ),
            ),
            Padding(
              padding: .symmetric(horizontal: 10.w, vertical: 12.h),
              child: Row(
                crossAxisAlignment: .center,
                children: [
                  GestureDetector(
                    onTap: onFavoriteTap,
                    child: Container(
                      width: 32.w,
                      height: 32.h,
                      decoration: const BoxDecoration(
                        color: AppColors.favoriteBtnBg,
                        shape: .circle,
                      ),
                      child: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite
                            ? AppColors.favoriteRed
                            : AppColors.white,
                        size: 18.sp,
                      ),
                    ),
                  ),

                  horizontalSpace(6),

                  Column(
                    crossAxisAlignment: .start,
                    mainAxisSize: .min,
                    children: [
                      Text(
                        product.name,
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: TextStyle(
                          fontFamily: AppFonts.cairo,
                          fontSize: 13.sp,
                          fontWeight: FontWeightHelper.bold,
                          color: AppColors.black,
                        ),
                      ),
                      verticalSpace(2),
                      Text(
                        "السعر : ${product.formattedPrice} ج",
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: TextStyle(
                          fontFamily: AppFonts.cairo,
                          fontSize: 11.sp,
                          fontWeight: FontWeightHelper.medium,
                          color: AppColors.darkGrey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
