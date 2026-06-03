import 'package:chucker_flutter/chucker_flutter.dart';
import 'package:go_router/go_router.dart';

import 'package:app_starterkit/configs/navigator_keys.dart';
import 'package:app_starterkit/configs/route/route_name.dart';
import 'package:app_starterkit/features/auth_login/view/login_page.dart';
import 'package:app_starterkit/features/home/view/home_page.dart';
import 'package:app_starterkit/features/splash/view/splash_page.dart';

/// ============================================================================
/// Routes — Konfigurasi GoRouter terpusat.
///
/// CARA MENAMBAH ROUTE BARU:
/// 1. Pastikan nama route sudah ditambahkan di RouteName
/// 2. Import halaman dari `features/<nama_fitur>/view/`
/// 3. Tambahkan GoRoute baru di dalam daftar routes[]
/// 4. Untuk nested route, tambahkan di dalam properti routes[] dari parent GoRoute
///
/// POLA NAVIGASI:
/// - context.goNamed(RouteName.xxx)         → Ganti seluruh stack
/// - context.pushNamed(RouteName.xxx)       → Push di atas stack
/// - context.pop()                          → Kembali ke halaman sebelumnya
/// - context.goNamed(RouteName.xxx,
///     queryParameters: {"key": "value"})   → Dengan query parameters
/// - context.pushNamed(RouteName.xxx,
///     extra: myObject)                     → Dengan data object
/// ============================================================================
class Routes {
  Routes._();

  static final router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: "/splash",
    // ignore: deprecated_member_use
    observers: [ChuckerFlutter.navigatorObserver],
    routerNeglect: true,
    routes: [
      // --- Splash Screen ---
      GoRoute(
        path: "/splash",
        name: RouteName.splash,
        builder: (context, state) => const SplashPage(),
      ),

      // --- Root Navigation ---
      GoRoute(
        path: "/",
        name: RouteName.navigation,
        builder: (context, state) => const HomePage(),
        routes: [
          // --- Auth ---
          GoRoute(
            path: "login",
            name: RouteName.login,
            builder: (context, state) => const LoginPage(),
          ),

          // TODO: Tambahkan route fitur baru di sini
          // GoRoute(
          //   path: "profile",
          //   name: RouteName.profile,
          //   builder: (context, state) => const ProfilePage(),
          // ),
        ],
      ),
    ],
  );
}
