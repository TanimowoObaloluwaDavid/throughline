import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Keeps the mobile composition intact when the app is opened on a wide screen.
class AppFrame extends StatelessWidget {
  const AppFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    final map = MapColors.of(context);
    final wide = screen.width > 520;

    return ColoredBox(
      color: map.shell,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              border: wide
                  ? Border.symmetric(
                      vertical: BorderSide(
                        color: Theme.of(context).colorScheme.outlineVariant,
                        width: 0.5,
                      ),
                    )
                  : null,
              boxShadow: wide
                  ? const [
                      BoxShadow(
                        color: Color(0x330B1F2A),
                        blurRadius: 50,
                        offset: Offset(0, 18),
                      ),
                    ]
                  : null,
            ),
            child: SizedBox.expand(child: child),
          ),
        ),
      ),
    );
  }
}
