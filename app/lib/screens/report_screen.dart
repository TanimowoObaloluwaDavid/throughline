import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/fixtures.dart';
import '../data/models.dart';
import '../theme/app_theme.dart';
import '../widgets/app_icons.dart';
import '../widgets/screen_chrome.dart';
import '../widgets/throughline_map.dart';
import '../widgets/ui_controls.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  int _step = 1;
  String _category = 'lift';
  int _severity = 0;
  final Set<int> _affects = {0};
  final TextEditingController _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppIconButton(
                    icon: Icons.close_rounded,
                    tooltip: 'Close report',
                    onPressed: () =>
                        context.canPop() ? context.pop() : context.go('/plan'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const MonoLabel('UNDER A MINUTE', size: 9),
                        const SizedBox(height: 4),
                        Text(
                          'Report a barrier',
                          style: AppText.display(
                            context,
                            size: 27,
                            height: 1.02,
                            letterSpacing: -0.9,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      '${_step.toString().padLeft(2, '0')} / 03',
                      style: AppText.mono(
                        context,
                        size: 8.5,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  for (var i = 1; i <= 3; i++) ...[
                    Expanded(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        height: 3,
                        decoration: BoxDecoration(
                          color: i <= _step
                              ? scheme.primary
                              : scheme.outlineVariant,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                    ),
                    if (i < 3) const SizedBox(width: 5),
                  ],
                ],
              ),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                transitionBuilder: (child, animation) {
                  final offset = Tween<Offset>(
                    begin: const Offset(0.02, 0),
                    end: Offset.zero,
                  ).animate(animation);
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(position: offset, child: child),
                  );
                },
                child: _step == 1
                    ? _StepOne(
                        key: const ValueKey(1),
                        category: _category,
                        onCategory: (value) =>
                            setState(() => _category = value),
                      )
                    : _step == 2
                        ? _StepTwo(
                            key: const ValueKey(2),
                            category: _category,
                            severity: _severity,
                            affects: _affects,
                            note: _note,
                            onSeverity: (value) =>
                                setState(() => _severity = value),
                            onAffect: (value) {
                              setState(() {
                                if (_affects.contains(value)) {
                                  _affects.remove(value);
                                } else {
                                  _affects.add(value);
                                }
                              });
                            },
                          )
                        : _Success(
                            key: const ValueKey(3),
                            onAnother: () => setState(() {
                              _step = 1;
                              _category = 'lift';
                              _severity = 0;
                              _affects
                                ..clear()
                                ..add(0);
                              _note.clear();
                            }),
                            onPlan: () => context.go('/plan'),
                          ),
              ),
            ),
            if (_step < 3)
              StickyFooter(
                note: "You'll review this before it goes live.",
                child: AppButton(
                  label: _step == 1 ? 'Continue' : 'Submit report',
                  icon: Icons.chevron_right_rounded,
                  onPressed: () {
                    FocusScope.of(context).unfocus();
                    setState(() => _step++);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _StepOne extends StatelessWidget {
  const _StepOne({
    super.key,
    required this.category,
    required this.onCategory,
  });

  final String category;
  final ValueChanged<String> onCategory;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "What's in the way?",
            style: AppText.ui(
              context,
              size: 20,
              weight: FontWeight.w700,
              letterSpacing: -0.4,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            'Choose the closest match. You can add detail next.',
            style: AppText.ui(
              context,
              size: 11.5,
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 2.15,
            children: [
              for (final item in reportCategories)
                _BarrierOption(
                  category: item,
                  selected: item.id == category,
                  onTap: () => onCategory(item.id),
                ),
            ],
          ),
          const SizedBox(height: 14),
          InfoBanner(
            icon: Icons.shield_outlined,
            text:
                'Reports are checked by two independent people before they go live.',
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const MonoLabel('RECENT NEARBY', size: 8.5),
              const Spacer(),
              Text(
                '2 VERIFIED',
                style: AppText.mono(
                  context,
                  size: 8,
                  color: scheme.onSurfaceVariant,
                  letterSpacing: 0.6,
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          for (final item in recentReports) _RecentReportRow(place: item),
        ],
      ),
    );
  }
}

class _BarrierOption extends StatelessWidget {
  const _BarrierOption({
    required this.category,
    required this.selected,
    required this.onTap,
  });

  final ReportCategory category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      label: '${category.title}, ${category.subtitle}',
      child: Material(
        color: selected ? scheme.primaryContainer : scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: selected ? scheme.primary : scheme.outlineVariant,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: selected
                            ? scheme.surface
                            : scheme.surfaceContainer,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Icon(
                        AppIcons.forKey(category.iconKey),
                        size: 18,
                        color: selected
                            ? scheme.primary
                            : scheme.onSurfaceVariant,
                      ),
                    ),
                    const Spacer(),
                    if (selected) ...[
                      const SizedBox(width: 16),
                      Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          color: scheme.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check_rounded,
                          size: 11,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 7),
                Text(
                  category.title,
                  style: AppText.ui(
                    context,
                    size: 12.5,
                    weight: FontWeight.w700,
                    height: 1.2,
                    color: selected
                        ? scheme.onPrimaryContainer
                        : scheme.onSurface,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  category.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.ui(
                    context,
                    size: 9,
                    color: selected
                        ? scheme.onPrimaryContainer.withValues(alpha: 0.75)
                        : scheme.onSurfaceVariant,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RecentReportRow extends StatelessWidget {
  const _RecentReportRow({required this.place});

  final PlaceSummary place;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 9),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(
              AppIcons.forKey(place.iconKey),
              size: 15,
              color: scheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  place.name,
                  style: AppText.ui(
                    context,
                    size: 11,
                    weight: FontWeight.w700,
                  ),
                ),
                Text(
                  place.subtitle,
                  style: AppText.ui(
                    context,
                    size: 9,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Text(
            'VERIFIED',
            style: AppText.mono(
              context,
              size: 7.5,
              color: scheme.primary,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _StepTwo extends StatelessWidget {
  const _StepTwo({
    super.key,
    required this.category,
    required this.severity,
    required this.affects,
    required this.note,
    required this.onSeverity,
    required this.onAffect,
  });

  final String category;
  final int severity;
  final Set<int> affects;
  final TextEditingController note;
  final ValueChanged<int> onSeverity;
  final ValueChanged<int> onAffect;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final categoryTitle = reportCategories
        .firstWhere((item) => item.id == category)
        .title;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Add the detail',
            style: AppText.ui(
              context,
              size: 20,
              weight: FontWeight.w700,
              letterSpacing: -0.4,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            'Photo and exact place help the next person.',
            style: AppText.ui(
              context,
              size: 11.5,
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          InkWell(
            onTap: () => showAppToast(context, 'Camera opened'),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: scheme.outlineVariant,
                  style: BorderStyle.solid,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.photo_camera_outlined,
                      size: 19,
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Add a photo',
                          style: AppText.ui(
                            context,
                            size: 11.5,
                            weight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'Optional · faces and plates will be blurred',
                          style: AppText.ui(
                            context,
                            size: 9.5,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.add_rounded,
                    size: 19,
                    color: scheme.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    width: 72,
                    height: 62,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        const ThroughlineMap(route: MapRoute.a),
                        Center(
                          child: Container(
                            width: 13,
                            height: 13,
                            decoration: BoxDecoration(
                              color: scheme.tertiary,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: scheme.surface,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const MonoLabel('LOCATION', size: 7.5),
                      const SizedBox(height: 2),
                      Text(
                        'Green Park station, lift 3',
                        style: AppText.ui(
                          context,
                          size: 10.5,
                          weight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Piccadilly north entrance',
                        style: AppText.ui(
                          context,
                          size: 9,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      GestureDetector(
                        onTap: () =>
                            showAppToast(context, 'Location picker opened'),
                        child: Text(
                          'Change',
                          style: AppText.ui(
                            context,
                            size: 9,
                            weight: FontWeight.w700,
                            color: scheme.primary,
                          ).copyWith(decoration: TextDecoration.underline),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'How much does it block you?',
            style: AppText.ui(
              context,
              size: 11.5,
              weight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 7),
          Row(
            children: [
              for (var i = 0; i < 3; i++) ...[
                Expanded(
                  child: _SeverityChoice(
                    label: ['Blocks my route', 'Makes it harder', 'Minor'][i],
                    selected: severity == i,
                    onTap: () => onSeverity(i),
                  ),
                ),
                if (i < 2) const SizedBox(width: 5),
              ],
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'This barrier affects',
            style: AppText.ui(
              context,
              size: 11.5,
              weight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 5,
            runSpacing: 5,
            children: [
              for (var i = 0; i < 5; i++)
                AppPill(
                  label: [
                    'Wheelchair',
                    'Stroller',
                    'Walker',
                    'Low vision',
                    'Sensory',
                  ][i],
                  selected: affects.contains(i),
                  compact: true,
                  onTap: () => onAffect(i),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Text(
                'Anything else?',
                style: AppText.ui(
                  context,
                  size: 11.5,
                  weight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(
                'Optional · 200 characters',
                style: AppText.ui(
                  context,
                  size: 9,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Container(
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: TextField(
              controller: note,
              maxLength: 200,
              maxLines: 3,
              minLines: 3,
              style: AppText.ui(context, size: 11.5, height: 1.4),
              decoration: InputDecoration(
                counterText: '',
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                fillColor: Colors.transparent,
                hintText:
                    'e.g. The lift is closed and there is no sign at street level.',
                hintStyle: AppText.ui(
                  context,
                  size: 11,
                  color: scheme.onSurfaceVariant,
                  height: 1.4,
                ),
                contentPadding: const EdgeInsets.all(10),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Barrier type: $categoryTitle',
            style: AppText.mono(
              context,
              size: 8,
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _SeverityChoice extends StatelessWidget {
  const _SeverityChoice({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: selected ? scheme.primaryContainer : scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(9),
          side: BorderSide(
            color: selected ? scheme.primary : scheme.outlineVariant,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(9),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 5),
            child: Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.ui(
                context,
                size: 9.5,
                weight: FontWeight.w700,
                color: selected
                    ? scheme.onPrimaryContainer
                    : scheme.onSurface,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Success extends StatelessWidget {
  const _Success({
    super.key,
    required this.onAnother,
    required this.onPlan,
  });

  final VoidCallback onAnother;
  final VoidCallback onPlan;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(26, 24, 26, 24),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            margin: const EdgeInsets.only(top: 12, bottom: 18),
            decoration: BoxDecoration(
              color: scheme.primary,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: scheme.primaryContainer,
                  blurRadius: 0,
                  spreadRadius: 8,
                ),
              ],
            ),
            child: Icon(
              Icons.check_rounded,
              size: 30,
              color: scheme.onPrimary,
            ),
          ),
          const MonoLabel('REPORT RECEIVED', size: 9),
          const SizedBox(height: 7),
          Text(
            'Thanks. This helps the next person.',
            textAlign: TextAlign.center,
            style: AppText.display(
              context,
              size: 29,
              height: 1.1,
              letterSpacing: -0.9,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Your report is pending verification. One more confirmation and it will appear on live routes.',
            textAlign: TextAlign.center,
            style: AppText.ui(
              context,
              size: 11.5,
              color: scheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Row(
              children: [
                Container(
                  width: 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: scheme.secondary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pending verification',
                        style: AppText.ui(
                          context,
                          size: 11,
                          weight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '1 of 2 confirmations',
                        style: AppText.ui(
                          context,
                          size: 9.5,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppButton(label: 'Report another barrier', onPressed: onAnother),
          const SizedBox(height: 2),
          AppButton(
            label: 'Back to plan',
            variant: AppButtonVariant.quiet,
            onPressed: onPlan,
          ),
        ],
      ),
    );
  }
}
