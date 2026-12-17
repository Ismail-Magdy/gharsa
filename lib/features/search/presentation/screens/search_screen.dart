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
import "package:gharsa/core/widgets/custom_app_bar.dart";
import "package:gharsa/core/widgets/error_screen.dart";
import "package:gharsa/features/favorites/presentation/cubit/favorites_cubit.dart";
import "package:gharsa/features/favorites/presentation/cubit/favorites_state.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/features/search/presentation/cubit/search_cubit.dart";
import "package:gharsa/features/search/presentation/cubit/search_state.dart";
import "package:skeletonizer/skeletonizer.dart";

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  static const List<ProductEntity> _skeletonProducts = [
    ProductEntity(
      id: 1,
      name: "كرز أحمر طازج",
      discount: 10.0,
      description: "",
      categoryName: "فواكة",
      categoryId: 4,
      price: 65.0,
      quantity: 10,
      imageCover: "",
      isActive: true,
      orderedDate: "",
      harvestDate: "",
      traderName: "",
    ),
    ProductEntity(
      id: 2,
      name: "موز أحمر طازج",
      discount: 0,
      description: "",
      categoryName: "فواكة",
      categoryId: 4,
      price: 236.0,
      quantity: 10,
      imageCover: "",
      isActive: true,
      orderedDate: "",
      harvestDate: "",
      traderName: "",
    ),
    ProductEntity(
      id: 3,
      name: "طماطم طازجة",
      discount: 5.0,
      description: "",
      categoryName: "خضار",
      categoryId: 7,
      price: 12.0,
      quantity: 10,
      imageCover: "",
      isActive: true,
      orderedDate: "",
      harvestDate: "",
      traderName: "",
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: const CustomAppBar(
        text: "ابدأ البحث",
        color: AppColors.black,
        leadingIcon: CupertinoIcons.chevron_forward,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: ValueListenableBuilder<TextEditingValue>(
              valueListenable: _searchController,
              builder: (context, value, _) {
                return TextField(
                  controller: _searchController,
                  autofocus: true,
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.right,
                  onChanged: context.read<SearchCubit>().onQueryChanged,
                  onSubmitted: context.read<SearchCubit>().searchImmediately,
                  style: TextStyle(
                    fontFamily: AppFonts.cairo,
                    fontSize: 14.sp,
                    color: AppColors.black,
                  ),
                  decoration: InputDecoration(
                    hintText: "ابحث عن منتج...",
                    hintStyle: TextStyle(
                      fontFamily: AppFonts.cairo,
                      fontSize: 14.sp,
                      color: AppColors.grey,
                    ),
                    prefixIcon: Icon(
                      CupertinoIcons.search,
                      color: AppColors.primaryColor,
                      size: 20.sp,
                    ),
                    suffixIcon: value.text.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              _searchController.clear();
                              context.read<SearchCubit>().onQueryChanged("");
                            },
                            icon: Icon(
                              CupertinoIcons.xmark_circle_fill,
                              color: AppColors.grey,
                              size: 18.sp,
                            ),
                          )
                        : null,
                    filled: true,
                    fillColor: AppColors.lightGrey,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 12.h,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14.r),
                      borderSide: BorderSide.none,
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<SearchCubit, SearchState>(
              builder: (context, state) {
                return switch (state) {
                  SearchInitial() => Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          CupertinoIcons.search,
                          size: 56.sp,
                          color: AppColors.primaryColor.withValues(alpha: 0.4),
                        ),
                        verticalSpace(12),
                        Text(
                          "ابحث عن منتجاتك المفضلة",
                          style: TextStyle(
                            fontFamily: AppFonts.cairo,
                            fontSize: 15.sp,
                            fontWeight: FontWeightHelper.medium,
                            color: AppColors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SearchLoading() => const Skeletonizer(
                    enabled: true,
                    child: _SearchResultsList(
                      products: _skeletonProducts,
                      favoriteIds: {},
                    ),
                  ),
                  SearchError() => ErrorScreen(
                    onRetry: () => context
                        .read<SearchCubit>()
                        .searchImmediately(_searchController.text),
                  ),
                  SearchSuccess(:final products, :final favoriteIds) =>
                    products.isEmpty
                        ? Center(
                            child: Text(
                              "لا توجد نتائج مطابقة لبحثك",
                              style: TextStyle(
                                fontFamily: AppFonts.cairo,
                                fontSize: 15.sp,
                                fontWeight: FontWeightHelper.medium,
                                color: AppColors.grey,
                              ),
                            ),
                          )
                        : _SearchResultsList(
                            products: products,
                            favoriteIds: favoriteIds,
                            onFavoriteTap: (id) =>
                                context.read<SearchCubit>().toggleFavorite(id),
                            onProductTap: (product) => context.pushNamed(
                              Routes.productDetailsScreen,
                              arguments: product.id,
                            ),
                          ),
                };
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchResultsList extends StatelessWidget {
  const _SearchResultsList({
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
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      itemCount: products.length,
      separatorBuilder: (_, _) => verticalSpace(12),
      itemBuilder: (context, index) {
        final product = products[index];
        return GestureDetector(
          onTap: () => onProductTap?.call(product),
          child: Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: AppColors.productCardBg,
              borderRadius: BorderRadius.circular(14.r),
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
                            placeholder: (_, _) => const Center(
                              child: CupertinoActivityIndicator(),
                            ),
                            errorWidget: (_, _, _) => Container(
                              color: AppColors.lightGrey,
                              child: Icon(
                                CupertinoIcons.photo,
                                color: AppColors.grey,
                                size: 24.sp,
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
                      Text(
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
                      verticalSpace(4),
                      if (product.discount > 0) ...[
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.discountBadgeRed,
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                          child: Text(
                            "خصم ${product.discount.toStringAsFixed(1)} ج",
                            style: TextStyle(
                              fontFamily: AppFonts.cairo,
                              fontSize: 10.sp,
                              fontWeight: FontWeightHelper.bold,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                        verticalSpace(4),
                      ],
                      Text(
                        "${product.formattedPrice} جنيهاً",
                        style: TextStyle(
                          fontFamily: AppFonts.cairo,
                          fontSize: 13.sp,
                          fontWeight: FontWeightHelper.semiBold,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                BlocBuilder<FavoritesCubit, FavoritesState>(
                  builder: (context, _) {
                    final favoritesCubit = context.read<FavoritesCubit>();
                    final isFav = favoritesCubit.isFavorite(product.id);
                    return GestureDetector(
                      onTap: () => favoritesCubit.toggleFavorite(product),
                      child: Container(
                        width: 34.w,
                        height: 34.w,
                        decoration: const BoxDecoration(
                          color: AppColors.favoriteBtnBg,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isFav
                              ? CupertinoIcons.heart_fill
                              : CupertinoIcons.heart,
                          color: isFav
                              ? AppColors.favoriteRed
                              : AppColors.white,
                          size: 18.sp,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
