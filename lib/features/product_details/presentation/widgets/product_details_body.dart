import "package:cached_network_image/cached_network_image.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/custom_button.dart";
import "package:gharsa/core/widgets/custom_feedback_dialog.dart";
import "package:gharsa/features/cart/presentation/cubit/cart_cubit.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";

class ProductDetailsBody extends StatefulWidget {
  const ProductDetailsBody({super.key, required this.product});

  final ProductEntity product;

  @override
  State<ProductDetailsBody> createState() => _ProductDetailsBodyState();
}

class _ProductDetailsBodyState extends State<ProductDetailsBody> {
  int _selectedQuantity = 1;

  void _increment() {
    setState(() => _selectedQuantity++);
  }

  void _decrement() {
    if (_selectedQuantity > 1) {
      setState(() => _selectedQuantity--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final totalPrice = product.price * _selectedQuantity;
    final formattedQty = _selectedQuantity.toString().padLeft(2, "0");

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18.r),
            child: SizedBox(
              width: double.infinity,
              height: 230.h,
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
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            ),
                            horizontalSpace(12),
                            Text(
                              "${product.price.toStringAsFixed(0)} جنيهاً",
                              style: TextStyle(
                                fontFamily: AppFonts.cairo,
                                fontSize: 16.sp,
                                fontWeight: FontWeightHelper.bold,
                                color: AppColors.black,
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
                        verticalSpace(24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: _increment,
                              child: Container(
                                width: 32.w,
                                height: 32.w,
                                decoration: const BoxDecoration(
                                  color: AppColors.primaryColor,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  CupertinoIcons.plus,
                                  color: AppColors.white,
                                  size: 16.sp,
                                ),
                              ),
                            ),
                            horizontalSpace(16),
                            Text(
                              formattedQty,
                              style: TextStyle(
                                fontFamily: AppFonts.cairo,
                                fontSize: 16.sp,
                                fontWeight: FontWeightHelper.bold,
                                color: AppColors.black,
                              ),
                            ),
                            horizontalSpace(16),
                            GestureDetector(
                              onTap: _decrement,
                              child: Container(
                                width: 32.w,
                                height: 32.w,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.primaryColor,
                                    width: 1.4,
                                  ),
                                ),
                                child: Icon(
                                  CupertinoIcons.minus,
                                  color: AppColors.primaryColor,
                                  size: 16.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                        verticalSpace(24),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 10.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(14.r),
                            border: Border.all(
                              color: AppColors.primaryColor,
                              width: 1,
                            ),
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
                                      border: Border.all(
                                        color: AppColors.primaryColor,
                                      ),
                                    ),
                                    child: Text(
                                      "$_selectedQuantity",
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
                        verticalSpace(20),
                      ],
                    ),
                  ),
                ),
                SafeArea(
                  top: false,
                  child: CustomButton(
                    text: "إضافة إلى السلة",
                    onPressed: () async {
                      await context.read<CartCubit>().addToCart(
                        product,
                        quantity: _selectedQuantity,
                      );
                      if (!context.mounted) return;
                      showFeedbackDialog(
                        context,
                        icon: CupertinoIcons.cart_badge_plus,
                        color: AppColors.primaryColor,
                        title: "تمت الإضافة",
                        message: "تم إضافة المنتج إلى السلة بنجاح",
                      );
                    },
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
