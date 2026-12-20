import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Responsive page shell that adapts smoothly from mobile to tablet and desktop.
class MobileWebShell extends StatelessWidget {
  const MobileWebShell({
    super.key,
    required this.child,
    this.maxContentWidth = 1160,
  });

  final Widget child;
  final double maxContentWidth;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surface,
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxContentWidth),
            child: child,
          ),
        ),
      ),
    );
  }
}
