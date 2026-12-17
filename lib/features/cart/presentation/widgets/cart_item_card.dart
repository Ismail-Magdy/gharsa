import "package:cached_network_image/cached_network_image.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/extensions/navigation_extension.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/features/cart/domain/entities/cart_item_entity.dart";
import "package:gharsa/features/cart/presentation/cubit/cart_cubit.dart";

class CartItemCard extends StatelessWidget {
  const CartItemCard({super.key, required this.item});

  final CartItemEntity item;

  @override
  Widget build(BuildContext context) {
    final product = item.product;
    final formattedQty = item.quantity.toString().padLeft(2, "0");

    return GestureDetector(
      onTap: () =>
          context.pushNamed(Routes.productDetailsScreen, arguments: product.id),
      child: Container(
        padding: .all(12.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: .circular(16.r),
          border: .all(color: AppColors.lightGrey),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: SizedBox(
                width: 82.w,
                height: 82.w,
                child: product.imageCover.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: product.imageCover,
                        fit: .cover,
                        placeholder: (_, _) =>
                            const Center(child: CupertinoActivityIndicator()),
                        errorWidget: (_, _, _) => Container(
                          color: AppColors.lightGrey,
                          child: Icon(
                            CupertinoIcons.photo,
                            color: AppColors.grey,
                            size: 26.sp,
                          ),
                        ),
                      )
                    : Container(
                        color: AppColors.lightGrey,
                        child: Icon(
                          CupertinoIcons.leaf_arrow_circlepath,
                          color: AppColors.primaryColor,
                          size: 28.sp,
                        ),
                      ),
              ),
            ),
            horizontalSpace(12),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          product.name,
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: TextStyle(
                            fontFamily: AppFonts.cairo,
                            fontSize: 14.sp,
                            fontWeight: FontWeightHelper.bold,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => context.read<CartCubit>().removeFromCart(
                          product.id,
                        ),
                        child: Icon(
                          CupertinoIcons.xmark_circle,
                          color: AppColors.grey,
                          size: 21.sp,
                        ),
                      ),
                    ],
                  ),
                  verticalSpace(6),
                  Text(
                    "السعر : ${product.price.toStringAsFixed(0)} جنيهاً",
                    style: TextStyle(
                      fontFamily: AppFonts.cairo,
                      fontSize: 12.sp,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  verticalSpace(4),
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text(
                        "الإجمالي : ${item.totalPrice.toStringAsFixed(0)} جنيهاً",
                        style: TextStyle(
                          fontFamily: AppFonts.cairo,
                          fontSize: 12.sp,
                          fontWeight: FontWeightHelper.bold,
                          color: AppColors.black,
                        ),
                      ),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => context
                                .read<CartCubit>()
                                .incrementQuantity(product.id),
                            child: Container(
                              width: 24.w,
                              height: 24.w,
                              decoration: const BoxDecoration(
                                color: AppColors.primaryColor,
                                shape: .circle,
                              ),
                              child: Icon(
                                CupertinoIcons.plus,
                                color: AppColors.white,
                                size: 14.sp,
                              ),
                            ),
                          ),
                          horizontalSpace(8),
                          Text(
                            formattedQty,
                            style: TextStyle(
                              fontFamily: AppFonts.cairo,
                              fontSize: 13.sp,
                              fontWeight: FontWeightHelper.bold,
                              color: AppColors.black,
                            ),
                          ),
                          horizontalSpace(8),
                          GestureDetector(
                            onTap: () => context
                                .read<CartCubit>()
                                .decrementQuantity(product.id),
                            child: Container(
                              width: 24.w,
                              height: 24.w,
                              decoration: BoxDecoration(
                                shape: .circle,
                                border: .all(
                                  color: AppColors.primaryColor,
                                  width: 1.2,
                                ),
                              ),
                              child: Icon(
                                CupertinoIcons.minus,
                                color: AppColors.primaryColor,
                                size: 14.sp,
                              ),
                            ),
                          ),
                        ],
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
