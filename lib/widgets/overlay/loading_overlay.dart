import 'package:flutter/material.dart';

import 'package:app_starterkit/configs/theme/app_colors.dart';

/// ============================================================================
/// Loading Overlay — Dialog loading global yang non-dismissible.
///
/// Gunakan showLoadingOverlay(context) untuk menampilkan dan
/// context.pop() atau Navigator.pop(context) untuk menutup.
///
/// PENGGUNAAN DI BLOC LISTENER:
/// ```dart
/// BlocListener<MyBloc, MyState>(
///   listener: (context, state) {
///     state.whenOrNull(
///       loading: () => showLoadingOverlay(context),
///       success: (data) {
///         context.pop(); // tutup loading
///         // handle success...
///       },
///       failed: (error) {
///         context.pop(); // tutup loading
///         // handle error...
///       },
///     );
///   },
/// )
/// ```
/// ============================================================================
void showLoadingOverlay(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: 0.3),
    builder: (context) => PopScope(
      canPop: false,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const SizedBox(
            height: 40,
            width: 40,
            child: CircularProgressIndicator(
              color: AppColors.primary,
              strokeWidth: 3,
            ),
          ),
        ),
      ),
    ),
  );
}
