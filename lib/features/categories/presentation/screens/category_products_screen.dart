import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/widgets/custom_app_bar.dart";
import "package:gharsa/core/widgets/error_screen.dart";
import "package:gharsa/features/categories/presentation/cubit/category_products_cubit.dart";
import "package:gharsa/features/categories/presentation/cubit/category_products_state.dart";
import "package:gharsa/features/categories/presentation/widgets/category_products_grid.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:skeletonizer/skeletonizer.dart";

class CategoryProductsArgs {
  const CategoryProductsArgs({
    required this.categoryId,
    required this.categoryName,
  });

  final int categoryId;
  final String categoryName;
}

class CategoryProductsScreen extends StatefulWidget {
  const CategoryProductsScreen({super.key, required this.args});

  final CategoryProductsArgs args;

  @override
  State<CategoryProductsScreen> createState() => _CategoryProductsScreenState();
}

class _CategoryProductsScreenState extends State<CategoryProductsScreen> {
  final ScrollController _scrollController = ScrollController();

  static const List<ProductEntity> _skeletonProducts = [
    ProductEntity(
      id: 1,
      name: "كرز أحمر طازج",
      discount: 0,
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
      name: "رمان بلدي",
      discount: 0,
      description: "",
      categoryName: "فواكة",
      categoryId: 4,
      price: 29.0,
      quantity: 10,
      imageCover: "",
      isActive: true,
      orderedDate: "",
      harvestDate: "",
      traderName: "",
    ),
    ProductEntity(
      id: 4,
      name: "طماطم طازجة",
      discount: 0,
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
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) {
      context.read<CategoryProductsCubit>().loadMoreProducts(
        widget.args.categoryId,
      );
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        text: widget.args.categoryName,
        color: AppColors.black,
      ),
      body: BlocBuilder<CategoryProductsCubit, CategoryProductsState>(
        builder: (context, state) {
          return switch (state) {
            CategoryProductsError() => ErrorScreen(
              onRetry: () => context
                  .read<CategoryProductsCubit>()
                  .getCategoryProducts(widget.args.categoryId),
            ),
            CategoryProductsInitial() ||
            CategoryProductsLoading() => const Skeletonizer(
              enabled: true,
              child: CategoryProductsGrid(
                products: _skeletonProducts,
                favoriteIds: {},
                isLoadingMore: false,
              ),
            ),
            CategoryProductsSuccess(
              :final products,
              :final favoriteIds,
              :final isLoadingMore,
            ) =>
              products.isEmpty
                  ? Center(
                      child: Text(
                        "لا توجد منتجات في هذا القسم حالياً",
                        style: TextStyle(
                          fontFamily: AppFonts.cairo,
                          fontSize: 15.sp,
                          color: AppColors.grey,
                        ),
                      ),
                    )
                  : RefreshIndicator(
                      color: AppColors.primaryColor,
                      onRefresh: () => context
                          .read<CategoryProductsCubit>()
                          .getCategoryProducts(widget.args.categoryId),
                      child: CategoryProductsGrid(
                        scrollController: _scrollController,
                        products: products,
                        favoriteIds: favoriteIds,
                        isLoadingMore: isLoadingMore,
                        onFavoriteTap: (id) => context
                            .read<CategoryProductsCubit>()
                            .toggleFavorite(id),
                      ),
                    ),
          };
        },
      ),
    );
  }
}

// 241
