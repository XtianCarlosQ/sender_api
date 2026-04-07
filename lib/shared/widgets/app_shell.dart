import 'package:flutter/material.dart';

/// Provides the responsive page shell shared by the phase 1 interface.
class AppShell extends StatelessWidget {
  /// Creates the shell with a compact header and a content container.
  const AppShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  /// Primary title shown above the main action.
  final String title;

  /// Supporting text that explains the current screen purpose.
  final String subtitle;

  /// Screen content rendered inside the main card container.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // We read the active theme once so all nested widgets share the same colors.
    final ThemeData theme = Theme.of(context);

    // The shell stays intentionally narrow to keep the important action visible
    // without forcing the user to scan a very wide layout.
    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              theme.scaffoldBackgroundColor,
              const Color(0xFFD7DDD8),
              const Color(0xFFE7E2D8),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAF8F4).withValues(alpha: 0.82),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.30)),
                    boxShadow: const <BoxShadow>[
                      BoxShadow(
                        color: Color(0x10000000),
                        blurRadius: 24,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(title, style: theme.textTheme.headlineMedium),
                      const SizedBox(height: 6),
                      Text(subtitle, style: theme.textTheme.bodyLarge),
                      const SizedBox(height: 18),
                      child,
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
