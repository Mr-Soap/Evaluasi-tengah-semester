import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_providers.dart';

class AppBackground extends StatelessWidget {
  final Widget child;
  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();

    return Container(
      decoration: BoxDecoration(
        image: theme.backgroundImage != null
            ? DecorationImage(
                image: AssetImage(theme.backgroundImage!),
                fit: BoxFit.cover,
              )
            : null,
        color: theme.backgroundImage == null
            ? theme.primaryColor.withValues(alpha: 0.08)
            : null,
      ),
      child: child,
    );
  }
}
