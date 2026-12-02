import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// Simple branded page header used instead of a default AppBar on tab pages.
class TabPageHeader extends StatelessWidget {
  const TabPageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final TextStyle? titleStyle = theme.textTheme.headlineSmall?.copyWith(
      height: 1.25,
      letterSpacing: -0.3,
    );
    final double titleHeight =
        (titleStyle?.fontSize ?? 24) * (titleStyle?.height ?? 1.25);
    final TextStyle? subtitleStyle = theme.textTheme.bodySmall?.copyWith(
      height: 1.3,
    );
    final double subtitleHeight = subtitle == null
        ? 0
        : (subtitleStyle?.fontSize ?? 12) * (subtitleStyle?.height ?? 1.3);
    // The extra half pixel absorbs text layout rounding that otherwise
    // overflows the fixed-height column by a fraction of a pixel.
    final double contentHeight = titleHeight + subtitleHeight + 0.5;
    // Nested SafeAreas are a no-op: pages that already wrap their body in one
    // (Beranda, Laporan) keep their own inset, the rest get the same status-bar
    // gap here.
    return SafeArea(
      top: true,
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.sm,
        ),
        child: SizedBox(
          height: contentHeight,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    SizedBox(
                      height: titleHeight,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          title,
                          style: titleStyle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    if (subtitle case final String text)
                      Text(
                        text,
                        style: subtitleStyle?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}
