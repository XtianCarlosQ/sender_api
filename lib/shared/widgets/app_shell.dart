import 'package:flutter/material.dart';

/// Provides the responsive page shell shared by the phase 1 interface.
class AppShell extends StatelessWidget {
  /// Creates the shell with a hero header and a content card.
  const AppShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  /// Primary title shown above the form.
  final String title;

  /// Supporting text that explains the current screen purpose.
  final String subtitle;

  /// Screen content rendered inside the main card container.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              theme.scaffoldBackgroundColor,
              const Color(0xFFE7F7F6),
              const Color(0xFFFDF8EF),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 860),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.48),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: Colors.white.withValues(alpha: 0.55)),
                    boxShadow: const <BoxShadow>[
                      BoxShadow(
                        color: Color(0x14006A6A),
                        blurRadius: 40,
                        offset: Offset(0, 24),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(title, style: theme.textTheme.headlineMedium),
                      const SizedBox(height: 12),
                      Text(subtitle, style: theme.textTheme.bodyLarge),
                      const SizedBox(height: 28),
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
