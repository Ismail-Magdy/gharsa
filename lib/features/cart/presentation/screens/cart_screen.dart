import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/custom_app_bar_with_no_leading.dart";
import "package:gharsa/core/widgets/error_screen.dart";
import "package:gharsa/features/cart/domain/entities/cart_item_entity.dart";
import "package:gharsa/features/cart/presentation/cubit/cart_cubit.dart";
import "package:gharsa/features/cart/presentation/cubit/cart_state.dart";
import "package:gharsa/features/cart/presentation/widgets/cart_loaded_body.dart";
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
              child: CartLoadedBody(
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
                        padding: .symmetric(horizontal: 24.w),
                        child: Column(
                          mainAxisAlignment: .center,
                          children: [
                            Container(
                              width: 88.w,
                              height: 88.h,
                              decoration: const BoxDecoration(
                                color: AppColors.productCardBg,
                                shape: .circle,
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
                              textAlign: .center,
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
                  : CartLoadedBody(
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

// 414
