import "package:flutter/material.dart";
import "package:flutter_localizations/flutter_localizations.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:gharsa/core/helpers/constants/app_constants.dart";
import "package:gharsa/core/routing/app_router.dart";
import "package:gharsa/core/theming/app_fonts.dart";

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
      builder: (context, child) => GestureDetector(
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
            child: child ?? const SizedBox.shrink(),
          ),
          theme: ThemeData(fontFamily: AppFonts.cairo),
          initialRoute: initialRoute,
          onGenerateRoute: appRouter.onGenerateRoute,
        ),
      ),
    );
  }
}
