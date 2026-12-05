import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import '../widgets/ui_controls.dart';

class PlusScreen extends StatefulWidget {
  const PlusScreen({super.key});

  @override
  State<PlusScreen> createState() => _PlusScreenState();
}

class _PlusScreenState extends State<PlusScreen> {
  bool _annual = true;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final price = _annual ? '£29.99' : '£3.99';
    final period = _annual ? 'per year' : 'per month';
    final note = _annual
        ? "That's £2.50 a month. Cancel anytime."
        : 'Billed monthly. Cancel anytime.';

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AppIconButton(
                    icon: Icons.close_rounded,
                    tooltip: 'Close Plus',
                    onPressed: () =>
                        context.canPop() ? context.pop() : context.go('/plan'),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      const BrandMark(size: 28),
                      const SizedBox(width: 7),
                      const MonoLabel('PLUS', size: 9.5),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
                decoration: BoxDecoration(
                  color: AppCover.ink,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'FOR LONGER, MORE COMPLEX JOURNEYS',
                      style: AppText.mono(
                        context,
                        size: 8,
                        color: AppCover.signal,
                        weight: FontWeight.w600,
                        letterSpacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Keep access open.',
                      style: AppText.display(
                        context,
                        size: 35,
                        color: AppCover.paper,
                        height: 1,
                        letterSpacing: -1.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Core navigation is always free. Plus adds the tools for everything else.',
                      style: AppText.ui(
                        context,
                        size: 12.5,
                        color: AppCover.muted,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 80,
                      child: Stack(
                        children: [
                          const Positioned.fill(
                            child: CustomPaint(painter: _PlusRoutePainter()),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Text(
                              'YOUR WAY, UNINTERRUPTED',
                              style: AppText.mono(
                                context,
                                size: 7,
                                color: AppCover.paper.withValues(alpha: 0.55),
                                letterSpacing: 0.7,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.fromLTRB(13, 8, 13, 5),
                child: Column(
                  children: [
                    _ComparisonRow(
                      label: '',
                      free: 'Free',
                      plus: 'Plus',
                      header: true,
                    ),
                    for (final item in [
                      ('Access-aware routing', true, true),
                      ('Live barrier alerts', true, true),
                      ('Offline city packs', false, true),
                      ('Multi-stop journeys', false, true),
                      ('Voice-first guidance', false, true),
                      ('Unlimited saved routes', true, true),
                    ])
                      _ComparisonRow(
                        label: item.$1,
                        free: item.$2,
                        plus: item.$3,
                        freeLabel: item.$1 == 'Unlimited saved routes'
                            ? '1 saved'
                            : null,
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: scheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: scheme.outlineVariant),
                ),
                child: Column(
                  children: [
                    _BillingToggle(
                      annual: _annual,
                      onChanged: (value) => setState(() => _annual = value),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          price,
                          style: AppText.display(
                            context,
                            size: 38,
                            height: 1,
                            letterSpacing: -1.3,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          period,
                          style: AppText.ui(
                            context,
                            size: 11.5,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        note,
                        style: AppText.ui(
                          context,
                          size: 10,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              AppButton(
                label: 'Start 7-day free trial',
                variant: AppButtonVariant.signal,
                onPressed: () =>
                    showAppToast(context, '7-day free trial started'),
              ),
              const SizedBox(height: 1),
              AppButton(
                label: 'Continue with Free',
                variant: AppButtonVariant.quiet,
                onPressed: () => context.go('/plan'),
              ),
              const SizedBox(height: 4),
              Text(
                '7 days free, then $price/$period. Renews automatically. '
                'Cancel in your app store settings. Restore purchases.',
                textAlign: TextAlign.center,
                style: AppText.ui(
                  context,
                  size: 10,
                  color: scheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.shield_outlined,
                      size: 14,
                      color: scheme.primary,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'No ads. No sale of location data. Safety features never paywalled.',
                        style: AppText.ui(
                          context,
                          size: 9,
                          color: scheme.onSurfaceVariant,
                          height: 1.4,
                        ),
                      ),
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

class _BillingToggle extends StatelessWidget {
  const _BillingToggle({required this.annual, required this.onChanged});

  final bool annual;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          _BillingOption(
            label: 'Monthly',
            selected: !annual,
            onTap: () => onChanged(false),
          ),
          _BillingOption(
            label: 'Annual',
            caption: 'Save 37%',
            selected: annual,
            onTap: () => onChanged(true),
          ),
        ],
      ),
    );
  }
}

class _BillingOption extends StatelessWidget {
  const _BillingOption({
    required this.label,
    required this.selected,
    required this.onTap,
    this.caption,
  });

  final String label;
  final String? caption;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        child: Material(
          color: selected ? scheme.surface : Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: selected
                ? BorderSide(color: scheme.outlineVariant, width: 0.5)
                : BorderSide.none,
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label,
                    style: AppText.ui(
                      context,
                      size: 11,
                      weight: FontWeight.w700,
                      color: selected
                          ? scheme.onSurface
                          : scheme.onSurfaceVariant,
                    ),
                  ),
                  if (caption != null) ...[
                    const SizedBox(width: 5),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: scheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        caption!,
                        style: AppText.mono(
                          context,
                          size: 6.5,
                          color: scheme.onSecondaryContainer,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ComparisonRow extends StatelessWidget {
  const _ComparisonRow({
    required this.label,
    required this.free,
    required this.plus,
    this.header = false,
    this.freeLabel,
  });

  final String label;
  final Object free;
  final Object plus;
  final bool header;
  final String? freeLabel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 7),
      decoration: BoxDecoration(
        border: header
            ? null
            : Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: AppText.ui(
                context,
                size: header ? 8 : 11,
                weight: header ? FontWeight.w500 : FontWeight.w500,
                color: header ? scheme.onSurfaceVariant : scheme.onSurface,
                height: 1.2,
              ),
            ),
          ),
          _ComparisonCell(
            value: free,
            header: header,
            freeLabel: freeLabel,
          ),
          _ComparisonCell(
            value: plus,
            header: header,
          ),
        ],
      ),
    );
  }
}

class _ComparisonCell extends StatelessWidget {
  const _ComparisonCell({
    required this.value,
    required this.header,
    this.freeLabel,
  });

  final Object value;
  final bool header;
  final String? freeLabel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: 52,
      child: Center(
        child: header
            ? Text(
                value as String,
                style: AppText.mono(
                  context,
                  size: 7.5,
                  color: scheme.onSurfaceVariant,
                  letterSpacing: 0.7,
                ),
              )
            : value is bool && value as bool
                ? Icon(
                    Icons.check_rounded,
                    size: 15,
                    color: scheme.primary,
                  )
                : Text(
                    freeLabel ?? '—',
                    style: AppText.ui(
                      context,
                      size: 9.5,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
      ),
    );
  }
}

class _PlusRoutePainter extends CustomPainter {
  const _PlusRoutePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(4, size.height - 6)
      ..cubicTo(
        size.width * 0.17,
        size.height - 10,
        size.width * 0.28,
        8,
        size.width * 0.46,
        8,
      )
      ..cubicTo(
        size.width * 0.64,
        8,
        size.width * 0.60,
        size.height * 0.45,
        size.width * 0.78,
        6,
      )
      ..cubicTo(
        size.width * 0.88,
        2,
        size.width * 0.92,
        2,
        size.width - 4,
        2,
      );

    canvas.drawPath(
      path,
      Paint()
        ..color = AppCover.teal
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = AppCover.signal
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round,
    );

    canvas.drawCircle(
      Offset(4, size.height - 6),
      7,
      Paint()..color = AppCover.teal,
    );
    canvas.drawCircle(
      Offset(size.width - 4, 2),
      9,
      Paint()..color = AppCover.signal,
    );
    canvas.drawCircle(
      Offset(size.width - 4, 2),
      9,
      Paint()
        ..color = AppCover.ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
