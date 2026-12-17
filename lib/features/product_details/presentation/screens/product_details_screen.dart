import "package:cached_network_image/cached_network_image.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/custom_app_bar.dart";
import "package:gharsa/core/widgets/custom_button.dart";
import "package:gharsa/core/widgets/custom_feedback_dialog.dart";
import "package:gharsa/core/widgets/error_screen.dart";
import "package:gharsa/features/favorites/presentation/cubit/favorites_cubit.dart";
import "package:gharsa/features/favorites/presentation/cubit/favorites_state.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/features/product_details/presentation/cubit/product_details_cubit.dart";
import "package:gharsa/features/product_details/presentation/cubit/product_details_state.dart";
import "package:skeletonizer/skeletonizer.dart";

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.productId});

  final int productId;

  static const ProductEntity _skeletonProduct = ProductEntity(
    id: 1,
    name: "كرز أحمر طازج",
    discount: 10.0,
    description:
        "كرز أحمر طازج وعالي الجودة منتقى بعناية من أفضل المزارع المحلية بمذاق رائع.",
    categoryName: "فواكة",
    categoryId: 4,
    price: 65.0,
    quantity: 76,
    imageCover: "",
    isActive: true,
    orderedDate: "",
    harvestDate: "",
    traderName: "أحمد حسن",
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        text: "تفاصيل المنتج",
        color: AppColors.black,
        leadingIcon: CupertinoIcons.chevron_forward,
      ),
      body: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
        builder: (context, state) {
          return switch (state) {
            ProductDetailsError() => ErrorScreen(
              onRetry: () => context
                  .read<ProductDetailsCubit>()
                  .getProductDetails(productId),
            ),
            ProductDetailsInitial() ||
            ProductDetailsLoading() => const Skeletonizer(
              enabled: true,
              child: _ProductDetailsBody(
                product: _skeletonProduct,
                isFavorite: false,
              ),
            ),
            ProductDetailsSuccess(:final product) =>
              BlocBuilder<FavoritesCubit, FavoritesState>(
                builder: (context, _) {
                  final favoritesCubit = context.read<FavoritesCubit>();
                  return _ProductDetailsBody(
                    product: product,
                    isFavorite: favoritesCubit.isFavorite(product.id),
                    onFavoriteTap: () => favoritesCubit.toggleFavorite(product),
                    onBuyTap: () {
                      showFeedbackDialog(
                        context,
                        icon: CupertinoIcons.cart_badge_plus,
                        color: AppColors.primaryColor,
                        title: "تمت الإضافة",
                        message: "تم إضافة المنتج إلى السلة بنجاح",
                      );
                    },
                  );
                },
              ),
          };
        },
      ),
    );
  }
}

class _ProductDetailsBody extends StatelessWidget {
  const _ProductDetailsBody({
    required this.product,
    required this.isFavorite,
    this.onFavoriteTap,
    this.onBuyTap,
  });

  final ProductEntity product;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;
  final VoidCallback? onBuyTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18.r),
            child: SizedBox(
              width: double.infinity,
              height: 240.h,
              child: product.imageCover.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: product.imageCover,
                      fit: BoxFit.cover,
                      placeholder: (_, _) =>
                          const Center(child: CupertinoActivityIndicator()),
                      errorWidget: (_, _, _) => Container(
                        color: AppColors.lightGrey,
                        child: Icon(
                          CupertinoIcons.photo,
                          color: AppColors.grey,
                          size: 40.sp,
                        ),
                      ),
                    )
                  : Container(
                      color: AppColors.lightGrey,
                      child: Icon(
                        CupertinoIcons.leaf_arrow_circlepath,
                        color: AppColors.primaryColor,
                        size: 48.sp,
                      ),
                    ),
            ),
          ),
        ),
        verticalSpace(8),
        Expanded(
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(20.w, 22.h, 20.w, 20.h),
            decoration: BoxDecoration(
              color: AppColors.detailsContainerBg,
              borderRadius: BorderRadius.vertical(top: Radius.circular(26.r)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                product.name,
                                style: TextStyle(
                                  fontFamily: AppFonts.cairo,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeightHelper.bold,
                                  color: AppColors.black,
                                ),
                              ),
                            ),
                            horizontalSpace(12),
                            Text(
                              "${product.formattedPrice} جنيه",
                              style: TextStyle(
                                fontFamily: AppFonts.cairo,
                                fontSize: 16.sp,
                                fontWeight: FontWeightHelper.bold,
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ],
                        ),
                        verticalSpace(12),
                        Text(
                          product.description.isNotEmpty
                              ? product.description
                              : "لا يوجد وصف متاح لهذا المنتج.",
                          style: TextStyle(
                            fontFamily: AppFonts.cairo,
                            fontSize: 14.sp,
                            height: 1.6,
                            color: AppColors.darkGrey,
                          ),
                        ),
                        verticalSpace(18),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "القسم: ${product.categoryName}",
                              style: TextStyle(
                                fontFamily: AppFonts.cairo,
                                fontSize: 14.sp,
                                fontWeight: FontWeightHelper.semiBold,
                                color: AppColors.black,
                              ),
                            ),
                            if (product.discount > 0)
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12.w,
                                  vertical: 4.h,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.discountBadgeRed,
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: Text(
                                  "خصم ${product.discount.toStringAsFixed(1)} جنيه",
                                  style: TextStyle(
                                    fontFamily: AppFonts.cairo,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeightHelper.bold,
                                    color: AppColors.white,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        verticalSpace(18),
                        Center(
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 18.w,
                              vertical: 10.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(24.r),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "عدد العناصر المتاحة : ",
                                  style: TextStyle(
                                    fontFamily: AppFonts.cairo,
                                    fontSize: 13.sp,
                                    fontWeight: FontWeightHelper.semiBold,
                                    color: AppColors.black,
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10.w,
                                    vertical: 4.h,
                                  ),
                                  decoration: const BoxDecoration(
                                    color: AppColors.primaryColor,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Text(
                                    "${product.quantity}",
                                    style: TextStyle(
                                      fontFamily: AppFonts.cairo,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeightHelper.bold,
                                      color: AppColors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        verticalSpace(16),
                        Text(
                          "اسم البائع: ${product.traderName}",
                          style: TextStyle(
                            fontFamily: AppFonts.cairo,
                            fontSize: 14.sp,
                            fontWeight: FontWeightHelper.semiBold,
                            color: AppColors.black,
                          ),
                        ),
                        verticalSpace(20),
                      ],
                    ),
                  ),
                ),
                SafeArea(
                  top: false,
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          text: "شراء المنتج",
                          onPressed: onBuyTap,
                        ),
                      ),
                      horizontalSpace(12),
                      GestureDetector(
                        onTap: onFavoriteTap,
                        child: Container(
                          width: 48.w,
                          height: 48.w,
                          decoration: const BoxDecoration(
                            color: AppColors.favoriteBtnBg,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isFavorite
                                ? CupertinoIcons.heart_fill
                                : CupertinoIcons.heart,
                            color: isFavorite
                                ? AppColors.favoriteRed
                                : AppColors.white,
                            size: 22.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
