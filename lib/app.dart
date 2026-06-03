import 'dart:ui' as ui;

import 'package:chucker_flutter/chucker_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:sizer/sizer.dart';

import 'package:app_starterkit/configs/navigator_keys.dart';
import 'package:app_starterkit/configs/route/routes.dart';
import 'package:app_starterkit/configs/theme/app_theme.dart';
import 'package:app_starterkit/widgets/buttons/app_filled_button.dart';

/// ============================================================================
/// MyApp — Root widget aplikasi.
///
/// Mengatur:
/// - Sizer untuk responsif UI
/// - MultiBlocProvider untuk global BLoCs
/// - MaterialApp.router dengan GoRouter
/// - Text scale clamping
/// - Chucker button di debug mode
///
/// TODO: Tambahkan global BlocProvider di MultiBlocProvider jika diperlukan.
/// ============================================================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final EdgeInsets safeAreaPadding = MediaQuery.of(context).padding;

    return Sizer(
      builder: (context, orientation, screenType) {
        return Directionality(
          textDirection: ui.TextDirection.ltr,
          child: ScaffoldMessenger(
            key: scaffoldMessengerKey,
            child: Scaffold(
              body: MultiBlocProvider(
                providers: [
                  // TODO: Tambahkan global BlocProvider di sini
                  // BlocProvider(create: (context) => CartBloc()),
                  // BlocProvider(create: (context) => ProfileBloc()),
                ],
                child: Padding(
                  padding: EdgeInsets.only(
                    left: safeAreaPadding.left,
                    bottom: safeAreaPadding.bottom,
                    right: safeAreaPadding.right,
                  ),
                  child: MaterialApp.router(
                    title: "App Starterkit",
                    theme: AppThemes.light(),
                    localizationsDelegates: context.localizationDelegates,
                    supportedLocales: context.supportedLocales,
                    locale: context.locale,
                    debugShowCheckedModeBanner: false,
                    builder: (context, child) {
                      final mediaQueryData = MediaQuery.of(context);
                      final scale = mediaQueryData.textScaler.clamp(
                        minScaleFactor: 1.0,
                        maxScaleFactor: 1.0,
                      );
                      return MediaQuery(
                        data: mediaQueryData.copyWith(textScaler: scale),
                        child: Stack(
                          children: [
                            child!,
                            if (kDebugMode) ...[
                              Align(
                                alignment: Alignment.topRight,
                                child: SafeArea(
                                  child: SizedBox(
                                    width: 10.w,
                                    child: AppFilledButton(
                                      padding: EdgeInsets.zero,
                                      text: "Show\nChucker",
                                      fontSize: 8,
                                      onPressed: () =>
                                          ChuckerFlutter.showChuckerScreen(),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                    routerConfig: Routes.router,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
