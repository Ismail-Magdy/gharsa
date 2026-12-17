import "package:cached_network_image/cached_network_image.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/features/cart/presentation/cubit/cart_cubit.dart";
import "package:gharsa/features/cart/presentation/cubit/cart_state.dart";
import "package:gharsa/features/favorites/presentation/cubit/favorites_cubit.dart";
import "package:gharsa/features/favorites/presentation/cubit/favorites_state.dart";
import "package:gharsa/features/favorites/presentation/widgets/favorite_button.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/core/helpers/spacing/spacing.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";

class ProductCard extends StatefulWidget {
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
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _isAddedToCart = false;

  FavoritesCubit? _maybeFavoritesCubit(BuildContext context) {
    try {
      return context.read<FavoritesCubit>();
    } on Object {
      return null;
    }
  }

  CartCubit? _maybeCartCubit(BuildContext context) {
    try {
      return context.read<CartCubit>();
    } on Object {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final favoritesCubit = _maybeFavoritesCubit(context);
    final cartCubit = _maybeCartCubit(context);

    return GestureDetector(
      onTap: widget.onTap,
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
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: .vertical(top: .circular(14.r)),
                    child: product.imageCover.isNotEmpty
                        ? CachedNetworkImage(
                            imageUrl: product.imageCover,
                            fit: .cover,
                            placeholder: (_, _) => const Center(
                              child: CupertinoActivityIndicator(),
                            ),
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
                  Positioned(
                    top: 8.h,
                    left: 8.w,
                    child: cartCubit != null
                        ? BlocBuilder<CartCubit, CartState>(
                            bloc: cartCubit,
                            builder: (context, _) {
                              final inCart = cartCubit.isInCart(product.id);
                              return _CartToggleButton(
                                isInCart: inCart,
                                onTap: () => cartCubit.toggleCartItem(product),
                              );
                            },
                          )
                        : _CartToggleButton(
                            isInCart: _isAddedToCart,
                            onTap: () => setState(
                              () => _isAddedToCart = !_isAddedToCart,
                            ),
                          ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: .symmetric(horizontal: 10.w, vertical: 12.h),
              child: Row(
                crossAxisAlignment: .center,
                children: [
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
                          fontSize: 14.sp,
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
                          fontSize: 12.sp,
                          fontWeight: FontWeightHelper.medium,
                          color: AppColors.darkGrey,
                        ),
                      ),
                    ],
                  ),

                  Spacer(),

                  if (favoritesCubit != null)
                    BlocBuilder<FavoritesCubit, FavoritesState>(
                      bloc: favoritesCubit,
                      builder: (context, _) {
                        final isFavorite = favoritesCubit.isFavorite(
                          product.id,
                        );
                        return FavoriteButton(
                          isFavorite: isFavorite,
                          onTap: () => favoritesCubit.toggleFavorite(product),
                        );
                      },
                    )
                  else
                    FavoriteButton(
                      isFavorite: widget.isFavorite,
                      onTap: widget.onFavoriteTap,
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

class _CartToggleButton extends StatelessWidget {
  const _CartToggleButton({required this.isInCart, required this.onTap});

  final bool isInCart;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28.w,
        height: 28.h,
        decoration: const BoxDecoration(
          color: AppColors.primaryColor,
          shape: BoxShape.circle,
        ),
        child: Icon(
          isInCart ? CupertinoIcons.checkmark : CupertinoIcons.plus,
          color: AppColors.white,
          size: 16.sp,
        ),
      ),
    );
  }
}
