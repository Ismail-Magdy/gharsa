import "package:cached_network_image/cached_network_image.dart";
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
import "package:gharsa/core/widgets/custom_button.dart";
import "package:gharsa/core/widgets/error_screen.dart";
import "package:gharsa/features/cart/domain/entities/cart_item_entity.dart";
import "package:gharsa/features/cart/presentation/cubit/cart_cubit.dart";
import "package:gharsa/features/cart/presentation/cubit/cart_state.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:skeletonizer/skeletonizer.dart";

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  static const List<CartItemEntity> _skeletonItems = [
    CartItemEntity(
      product: ProductEntity(
        id: 1,
        name: "سلة خضروات متنوعة",
        discount: 0,
        description: "",
        categoryName: "خضار",
        categoryId: 7,
        price: 36.0,
        quantity: 10,
        imageCover: "",
        isActive: true,
        orderedDate: "",
        harvestDate: "",
        traderName: "",
      ),
      quantity: 2,
    ),
    CartItemEntity(
      product: ProductEntity(
        id: 2,
        name: "تفاح أحمر طازج",
        discount: 0,
        description: "",
        categoryName: "فواكة",
        categoryId: 4,
        price: 58.0,
        quantity: 10,
        imageCover: "",
        isActive: true,
        orderedDate: "",
        harvestDate: "",
        traderName: "",
      ),
      quantity: 1,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBarWithNoLeading(text: "السلة"),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          return switch (state) {
            CartError() => ErrorScreen(
              onRetry: () => context.read<CartCubit>().loadCart(),
            ),
            CartInitial() || CartLoading() => Skeletonizer(
              enabled: true,
              child: _CartLoadedBody(
                items: _skeletonItems,
                totalItemsCount: 3,
                totalPrice: 130.0,
              ),
            ),
            CartLoaded(
              :final items,
              :final totalItemsCount,
              :final totalPrice,
            ) =>
              items.isEmpty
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
                                CupertinoIcons.cart,
                                size: 42.sp,
                                color: AppColors.primaryColor,
                              ),
                            ),
                            verticalSpace(20),
                            Text(
                              "السلة فارغة حالياً",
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
                  : _CartLoadedBody(
                      items: items,
                      totalItemsCount: totalItemsCount,
                      totalPrice: totalPrice,
                    ),
          };
        },
      ),
    );
  }
}

class _CartLoadedBody extends StatelessWidget {
  const _CartLoadedBody({
    required this.items,
    required this.totalItemsCount,
    required this.totalPrice,
  });

  final List<CartItemEntity> items;
  final int totalItemsCount;
  final double totalPrice;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            itemCount: items.length,
            separatorBuilder: (_, _) => verticalSpace(12),
            itemBuilder: (context, index) => _CartItemCard(item: items[index]),
          ),
        ),
        Container(
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(20.w, 18.h, 20.w, 96.h),
          decoration: BoxDecoration(
            color: AppColors.detailsContainerBg,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(color: AppColors.primaryColor, width: 1),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "عدد العناصر : ",
                          style: TextStyle(
                            fontFamily: AppFonts.cairo,
                            fontSize: 13.sp,
                            fontWeight: FontWeightHelper.semiBold,
                            color: AppColors.primaryColor,
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.all(6.w),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.primaryColor),
                          ),
                          child: Text(
                            "$totalItemsCount",
                            style: TextStyle(
                              fontFamily: AppFonts.cairo,
                              fontSize: 12.sp,
                              fontWeight: FontWeightHelper.bold,
                              color: AppColors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "الإجمالي : ${totalPrice.toStringAsFixed(0)} جنيهاً",
                      style: TextStyle(
                        fontFamily: AppFonts.cairo,
                        fontSize: 13.sp,
                        fontWeight: FontWeightHelper.bold,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),
              ),
              verticalSpace(14),
              CustomButton(
                text: "تأكيد",
                onPressed: () async {
                  await context.read<CartCubit>().clearCart();
                  if (!context.mounted) return;
                  context.pushNamed(Routes.orderConfirmedScreen);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CartItemCard extends StatelessWidget {
  const _CartItemCard({required this.item});

  final CartItemEntity item;

  @override
  Widget build(BuildContext context) {
    final product = item.product;
    final formattedQty = item.quantity.toString().padLeft(2, "0");

    return GestureDetector(
      onTap: () => context.pushNamed(
        Routes.productDetailsScreen,
        arguments: product.id,
      ),
      child: Container(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.lightGrey),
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
                        fit: BoxFit.cover,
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          product.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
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
                          size: 20.sp,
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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                shape: BoxShape.circle,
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
                                shape: BoxShape.circle,
                                border: Border.all(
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
