import 'package:flutter/material.dart';

/// ============================================================================
/// Navigator Keys — Global keys untuk akses navigasi tanpa BuildContext.
///
/// Digunakan oleh GoRouter dan DioHelper interceptor (auto-logout pada 401).
/// ============================================================================

/// Global navigator key untuk GoRouter.
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

/// Global scaffold messenger key untuk menampilkan SnackBar tanpa context.
final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();
