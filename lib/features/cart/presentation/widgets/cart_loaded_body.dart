import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/custom_button.dart";
import "package:gharsa/features/cart/domain/entities/cart_item_entity.dart";
import "package:gharsa/features/cart/presentation/cubit/cart_cubit.dart";
import "package:gharsa/features/cart/presentation/widgets/cart_item_card.dart";

class CartLoadedBody extends StatelessWidget {
  const CartLoadedBody({
    super.key,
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
            padding: .symmetric(horizontal: 16.w, vertical: 12.h),
            itemCount: items.length,
            separatorBuilder: (_, _) => verticalSpace(12),
            itemBuilder: (context, index) => CartItemCard(item: items[index]),
          ),
        ),
        Container(
          width: .infinity,
          padding: .fromLTRB(20.w, 18.h, 20.w, 96.h),
          decoration: BoxDecoration(
            color: AppColors.detailsContainerBg,
            borderRadius: .vertical(top: .circular(24.r)),
          ),
          child: Column(
            mainAxisSize: .min,
            children: [
              Container(
                padding: .symmetric(horizontal: 16.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: .circular(14.r),
                  border: .all(color: AppColors.primaryColor, width: 1),
                ),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          "عدد العناصر : ",
                          style: TextStyle(
                            fontFamily: AppFonts.cairo,
                            fontSize: 15.sp,
                            fontWeight: FontWeightHelper.semiBold,
                            color: AppColors.primaryColor,
                          ),
                        ),
                        Container(
                          padding: .all(6.w),
                          decoration: BoxDecoration(
                            shape: .circle,
                            border: .all(color: AppColors.primaryColor),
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
                  // Capture before clearing: the empty cart swaps this widget out.
                  final navigator = Navigator.of(context);
                  await context.read<CartCubit>().clearCart();
                  navigator.pushNamed(Routes.orderConfirmedScreen);
                },
              ),

              verticalSpace(15),
            ],
          ),
        ),
      ],
    );
  }
}
