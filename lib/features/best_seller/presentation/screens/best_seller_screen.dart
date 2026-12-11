import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/features/best_seller/presentation/widget/best_seller_grid.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/widgets/custom_app_bar.dart";
import "package:gharsa/core/widgets/error_screen.dart";
import "package:gharsa/features/best_seller/presentation/cubit/best_seller_cubit.dart";
import "package:gharsa/features/best_seller/presentation/cubit/best_seller_state.dart";
import "package:skeletonizer/skeletonizer.dart";

class BestSellerScreen extends StatefulWidget {
  const BestSellerScreen({super.key});

  @override
  State<BestSellerScreen> createState() => _BestSellerScreenState();
}

class _BestSellerScreenState extends State<BestSellerScreen> {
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
    ProductEntity(
      id: 5,
      name: "فول الصويا",
      discount: 0,
      description: "",
      categoryName: "بقوليات",
      categoryId: 9,
      price: 34.0,
      quantity: 10,
      imageCover: "",
      isActive: true,
      orderedDate: "",
      harvestDate: "",
      traderName: "",
    ),
    ProductEntity(
      id: 6,
      name: "كوسة بلدي",
      discount: 0,
      description: "",
      categoryName: "خضار",
      categoryId: 7,
      price: 24.0,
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
      context.read<BestSellerCubit>().loadMoreProducts();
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
      appBar: const CustomAppBar(text: "الأكثر مبيعاً", color: AppColors.black),
      body: BlocBuilder<BestSellerCubit, BestSellerState>(
        builder: (context, state) {
          return switch (state) {
            BestSellerError() => ErrorScreen(
              onRetry: () =>
                  context.read<BestSellerCubit>().getBestSellerProducts(),
            ),
            BestSellerInitial() || BestSellerLoading() => Skeletonizer(
              enabled: true,
              child: BestSellerGrid(
                products: _skeletonProducts,
                favoriteIds: const {},
                isLoadingMore: false,
              ),
            ),
            BestSellerSuccess(
              :final products,
              :final favoriteIds,
              :final isLoadingMore,
            ) =>
              products.isEmpty
                  ? Center(
                      child: Text(
                        "لا توجد منتجات متاحة حالياً",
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
                          .read<BestSellerCubit>()
                          .getBestSellerProducts(),
                      child: BestSellerGrid(
                        scrollController: _scrollController,
                        products: products,
                        favoriteIds: favoriteIds,
                        isLoadingMore: isLoadingMore,
                        onFavoriteTap: (id) =>
                            context.read<BestSellerCubit>().toggleFavorite(id),
                      ),
                    ),
          };
        },
      ),
    );
  }
}
