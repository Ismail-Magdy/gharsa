import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/theming/app_colors.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/theming/font_weight_helper.dart";
import "package:gharsa/core/widgets/exit_confirmation_wrapper.dart";
import "package:gharsa/features/favorites/presentation/screens/favorites_screen.dart";
import "package:gharsa/features/home/presentation/screens/home_screen.dart";
import "package:gharsa/features/home/presentation/widgets/custom_home_drawer.dart";
import "package:gharsa/features/profile/presentation/screens/profile_screen.dart";
import "package:gharsa/features/root/cubit/root_cubit.dart";
import "package:gharsa/features/root/cubit/root_state.dart";
import "package:gharsa/features/root/widgets/root_bottom_nav_bar.dart";

class RootScreen extends StatelessWidget {
  const RootScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ExitConfirmationWrapper(
      child: Scaffold(
        backgroundColor: AppColors.white,
        extendBody: true,
        drawer: const CustomHomeDrawer(),
        body: BlocBuilder<RootCubit, RootState>(
          builder: (context, state) {
            final currentIndex = switch (state) {
              RootTabChanged(:final currentIndex) => currentIndex,
            };
            return Stack(
              children: [
                IndexedStack(
                  index: currentIndex,
                  children: const [
                    HomeScreen(),
                    _PlaceholderTabScreen(title: "Cart Screen"),
                    FavoritesScreen(),
                    ProfileScreen(),
                  ],
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: RootBottomNavBar(
                    currentIndex: currentIndex,
                    onTabSelected: context.read<RootCubit>().changeTab,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _PlaceholderTabScreen extends StatelessWidget {
  const _PlaceholderTabScreen({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        title,
        style: TextStyle(
          fontFamily: AppFonts.cairo,
          fontSize: 20.sp,
          fontWeight: FontWeightHelper.bold,
          color: AppColors.primaryColor,
        ),
      ),
    );
  }
}
