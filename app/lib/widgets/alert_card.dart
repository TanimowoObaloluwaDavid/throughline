import 'package:flutter/material.dart';

import '../data/models.dart';
import '../theme/app_theme.dart';
import 'app_icons.dart';
import 'ui_controls.dart';

class AlertCard extends StatelessWidget {
  const AlertCard({
    super.key,
    required this.alert,
    this.onAction,
    this.onConfirm,
  });

  final BarrierAlert alert;
  final VoidCallback? onAction;
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final verified = alert.status == VerificationStatus.verified;
    final typeLabel = switch (alert.type) {
      AlertType.lift => 'LIFT OUTAGE',
      AlertType.works => 'PAVEMENT WORKS',
      AlertType.sensory => 'SENSORY',
      AlertType.surface => 'SURFACE',
    };

    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: scheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 3,
              color: verified ? scheme.tertiary : scheme.outline,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: scheme.errorContainer,
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Icon(
                            AppIcons.forAlertType(alert.type),
                            size: 20,
                            color: scheme.onErrorContainer,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MonoLabel(
                                typeLabel,
                                size: 8.5,
                                color: scheme.tertiary,
                                weight: FontWeight.w600,
                                letterSpacing: 1,
                              ),
                              const SizedBox(height: 3),
                              Text(
                                alert.title,
                                style: AppText.ui(
                                  context,
                                  size: 16,
                                  weight: FontWeight.w700,
                                  height: 1.2,
                                  letterSpacing: -0.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        StatusChip(
                          label: verified ? 'Verified' : 'Unverified',
                          verified: verified,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      alert.body,
                      style: AppText.ui(
                        context,
                        size: 13,
                        height: 1.5,
                        color: scheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 9,
                      runSpacing: 4,
                      children: [
                        _meta(alert.distance),
                        _meta(alert.updated),
                        _meta(
                          '${alert.confirmations} '
                          '${alert.confirmations == 1 ? 'confirmation' : 'confirmations'}',
                        ),
                      ],
                    ),
                    const SizedBox(height: 13),
                    Row(
                      children: [
                        AppButton(
                          label: alert.action,
                          onPressed: onAction,
                          compact: true,
                          expand: false,
                          height: 44,
                        ),
                        const SizedBox(width: 14),
                        TextButton(
                          onPressed: onConfirm,
                          style: TextButton.styleFrom(
                            foregroundColor: scheme.primary,
                            minimumSize: const Size(48, 44),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                          ),
                          child: Text(
                            'Confirm',
                            style: AppText.ui(
                              context,
                              size: 12.5,
                              weight: FontWeight.w700,
                              color: scheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _meta(String text) {
    return Builder(
      builder: (context) => Text(
        text,
        style: AppText.mono(
          context,
          size: 8.8,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          letterSpacing: 0.1,
        ),
      ),
    );
  }
}
