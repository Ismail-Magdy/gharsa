import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/widgets/custom_app_bar.dart";
import "package:gharsa/core/widgets/error_screen.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/features/product_details/presentation/cubit/product_details_cubit.dart";
import "package:gharsa/features/product_details/presentation/cubit/product_details_state.dart";
import "package:gharsa/features/product_details/presentation/widgets/product_details_body.dart";
import "package:skeletonizer/skeletonizer.dart";

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.productId});

  final int productId;

  static const ProductEntity _skeletonProduct = ProductEntity(
    id: 1,
    name: "كرز أحمر طازج",
    discount: 10.0,
    description: "كرز أحمر طازج وعالي الجودة منتقى بعناية من أفضل المزارع المحلية بمذاق رائع.",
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
              child: ProductDetailsBody(product: _skeletonProduct),
            ),
            ProductDetailsSuccess(:final product) => ProductDetailsBody(
              product: product,
            ),
          };
        },
      ),
    );
  }
}

// 337
