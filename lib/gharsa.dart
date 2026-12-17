import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_localizations/flutter_localizations.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/di/dependency_injection.dart";
import "package:gharsa/core/helpers/constants/app_constants.dart";
import "package:gharsa/core/networking/connectivity/connectivity_cubit.dart";
import "package:gharsa/core/networking/connectivity/connectivity_state.dart";
import "package:gharsa/core/routing/app_router.dart";
import "package:gharsa/core/theming/app_fonts.dart";
import "package:gharsa/core/widgets/offline_mode_widget.dart";

class Gharsa extends StatelessWidget {
  final String? initialRoute;
  final AppRouter appRouter;

  const Gharsa({super.key, this.initialRoute, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(
        AppConstants.designWidth,
        AppConstants.designHeight,
      ),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => BlocProvider.value(
        value: getIt<ConnectivityCubit>()..startMonitoring(),
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            locale: const Locale("ar"),
            supportedLocales: const [Locale("ar")],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            builder: (context, child) => Directionality(
              textDirection: .rtl,
              child: BlocBuilder<ConnectivityCubit, ConnectivityState>(
                builder: (context, state) {
                  return Stack(
                    children: [
                      child ?? const SizedBox.shrink(),
                      if (state is ConnectivityOffline)
                        Positioned.fill(
                          child: OfflineModeWidget(
                            isChecking: state.isChecking,
                            onRetry: () =>
                                context.read<ConnectivityCubit>().checkNow(),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
            theme: ThemeData(fontFamily: AppFonts.cairo),
            initialRoute: initialRoute,
            onGenerateRoute: appRouter.onGenerateRoute,
          ),
        ),
      ),
    );
  }
}
