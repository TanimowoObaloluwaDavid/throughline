import 'package:flutter/material.dart';

import '../data/models.dart';
import '../theme/app_theme.dart';
import 'access_score.dart';
import 'throughline_map.dart';
import 'ui_controls.dart';

class RouteCard extends StatelessWidget {
  const RouteCard({
    super.key,
    required this.route,
    required this.selected,
    this.onTap,
    this.onStart,
    this.onPreview,
    this.onWhy,
    this.compact = false,
  });

  final RouteOption route;
  final bool selected;
  final VoidCallback? onTap;
  final VoidCallback? onStart;
  final VoidCallback? onPreview;
  final VoidCallback? onWhy;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(AppRadius.card);

    return Semantics(
      selected: selected,
      button: onTap != null,
      label: '${route.title}, ${route.meta}, access score ${route.score}',
      child: Material(
        color: scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: selected ? scheme.primary : scheme.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 104,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ThroughlineMap(route: route.mapRoute),
                    if (route.recommended)
                      Positioned(
                        left: 9,
                        top: 9,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.secondary,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'RECOMMENDED',
                            style: AppText.mono(
                              context,
                              size: 8,
                              color: scheme.onSecondary,
                              weight: FontWeight.w600,
                              letterSpacing: 0.7,
                            ),
                          ),
                        ),
                      ),
                    Positioned(
                      right: 9,
                      top: 9,
                      child: AccessScore(
                        score: route.score,
                        size: 46,
                        compact: true,
                        style: AccessScoreStyle.badge,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 11, 14, 11),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            route.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.ui(
                              context,
                              size: 15,
                              weight: FontWeight.w700,
                              height: 1.25,
                              letterSpacing: -0.2,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Row(
                            children: [
                              Icon(
                                Icons.check_rounded,
                                size: 13,
                                color: scheme.primary,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                '${route.verifiedDaysAgo}d',
                                style: AppText.mono(
                                  context,
                                  size: 8.5,
                                  color: scheme.primary,
                                  weight: FontWeight.w600,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      route.meta,
                      style: AppText.ui(
                        context,
                        size: 10,
                        color: scheme.onSurfaceVariant,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: route.tags
                          .map(
                            (tag) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: scheme.surfaceContainer,
                                borderRadius: BorderRadius.circular(7),
                              ),
                              child: Text(
                                tag,
                                style: AppText.ui(
                                  context,
                                  size: 9,
                                  color: scheme.onSurfaceVariant,
                                  height: 1.15,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 9),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(top: 5),
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: route.recommended
                                ? scheme.secondary
                                : scheme.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            route.note,
                            style: AppText.ui(
                              context,
                              size: 9.5,
                              color: scheme.onSurfaceVariant,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 13),
                    Row(
                      children: [
                        AppButton(
                          label: 'Start',
                          onPressed: onStart,
                          compact: true,
                          expand: false,
                          height: 42,
                        ),
                        const SizedBox(width: 7),
                        AppButton(
                          label: 'Preview',
                          onPressed: onPreview,
                          variant: AppButtonVariant.secondary,
                          compact: true,
                          expand: false,
                          height: 42,
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: onWhy,
                          style: TextButton.styleFrom(
                            foregroundColor: scheme.primary,
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            minimumSize: const Size(44, 44),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            'Why ${route.score}?',
                            style: AppText.ui(
                              context,
                              size: 12,
                              weight: FontWeight.w700,
                              color: scheme.primary,
                            ).copyWith(decoration: TextDecoration.underline),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
