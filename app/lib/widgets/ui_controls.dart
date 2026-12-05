import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum AppButtonVariant { primary, signal, secondary, quiet, coverQuiet }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.expand = true,
    this.height = 56,
    this.compact = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;
  final bool expand;
  final double height;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final enabled = onPressed != null;

    late final Color background;
    late final Color foreground;
    BorderSide? border;

    switch (variant) {
      case AppButtonVariant.primary:
        background = scheme.primary;
        foreground = scheme.onPrimary;
      case AppButtonVariant.signal:
        background = scheme.secondary;
        foreground = scheme.onSecondary;
      case AppButtonVariant.secondary:
        background = scheme.surface;
        foreground = scheme.onSurface;
        border = BorderSide(color: scheme.outline);
      case AppButtonVariant.quiet:
        background = Colors.transparent;
        foreground = scheme.primary;
      case AppButtonVariant.coverQuiet:
        background = Colors.transparent;
        foreground = AppCover.paper;
    }

    final radius = BorderRadius.circular(AppRadius.control);
    final shape = RoundedRectangleBorder(
      borderRadius: radius,
      side: border ?? BorderSide.none,
    );

    final child = Row(
      mainAxisSize: compact ? MainAxisSize.min : MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppText.ui(
            context,
            size: compact ? 13 : 16,
            weight: FontWeight.w700,
            color: foreground,
            height: 1.1,
            letterSpacing: -0.1,
          ),
        ),
        if (icon != null) ...[
          const SizedBox(width: 10),
          Icon(icon, size: compact ? 17 : 20, color: foreground),
        ],
      ],
    );

    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: SizedBox(
        width: expand ? double.infinity : null,
        height: variant == AppButtonVariant.quiet ||
                variant == AppButtonVariant.coverQuiet
            ? 46
            : height,
        child: Material(
          color: background,
          shape: shape,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            customBorder: shape,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: compact ? 14 : 18),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.size = 42,
    this.cover = false,
    this.selected = false,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;
  final double size;
  final bool cover;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final background = cover
        ? AppCover.paper.withValues(alpha: 0.08)
        : selected
            ? scheme.primaryContainer
            : scheme.surface;
    final foreground = cover
        ? AppCover.paper
        : selected
            ? scheme.onPrimaryContainer
            : scheme.onSurface;
    final border = BorderSide(
      color: cover
          ? AppCover.line
          : selected
              ? scheme.primary.withValues(alpha: 0.35)
              : scheme.outlineVariant,
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
      side: border,
    );

    final button = Opacity(
      opacity: onPressed == null ? 0.45 : 1,
      child: Material(
        color: background,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          customBorder: shape,
          child: SizedBox(
            width: size,
            height: size,
            child: Icon(icon, size: 21, color: foreground),
          ),
        ),
      ),
    );

    if (tooltip == null) return button;
    return Tooltip(message: tooltip!, child: button);
  }
}

enum PillTone { neutral, teal, signal, coral, ink }

class AppPill extends StatelessWidget {
  const AppPill({
    super.key,
    required this.label,
    this.icon,
    this.selected = false,
    this.tone = PillTone.neutral,
    this.onTap,
    this.compact = false,
    this.semanticLabel,
  });

  final String label;
  final IconData? icon;
  final bool selected;
  final PillTone tone;
  final VoidCallback? onTap;
  final bool compact;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (background, foreground, border) = switch (tone) {
      PillTone.teal => (
          scheme.primaryContainer,
          scheme.onPrimaryContainer,
          scheme.primary.withValues(alpha: 0.22),
        ),
      PillTone.signal => (
          scheme.secondaryContainer,
          scheme.onSecondaryContainer,
          scheme.secondary.withValues(alpha: 0.35),
        ),
      PillTone.coral => (
          scheme.errorContainer,
          scheme.onErrorContainer,
          scheme.error.withValues(alpha: 0.25),
        ),
      PillTone.ink => (scheme.inverseSurface, scheme.onInverseSurface, scheme.inverseSurface),
      PillTone.neutral => (scheme.surface, scheme.onSurface, scheme.outlineVariant),
    };

    final resolvedBackground = selected ? scheme.inverseSurface : background;
    final resolvedForeground = selected ? scheme.onInverseSurface : foreground;

    final pill = Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 11,
        vertical: compact ? 5 : 8,
      ),
      decoration: BoxDecoration(
        color: resolvedBackground,
        borderRadius: BorderRadius.circular(AppRadius.chip),
        border: Border.all(
          color: selected ? scheme.inverseSurface : border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: compact ? 13 : 15, color: resolvedForeground),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: AppText.ui(
              context,
              size: compact ? 10 : 12,
              weight: FontWeight.w700,
              color: resolvedForeground,
              height: 1.1,
            ),
          ),
        ],
      ),
    );

    if (onTap == null) {
      return Semantics(label: semanticLabel ?? label, child: pill);
    }

    return Semantics(
      button: true,
      selected: selected,
      label: semanticLabel ?? label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.chip),
          child: pill,
        ),
      ),
    );
  }
}

class MonoLabel extends StatelessWidget {
  const MonoLabel(
    this.text, {
    super.key,
    this.size = 9.5,
    this.color,
    this.weight = FontWeight.w500,
    this.letterSpacing = 1.1,
    this.textAlign,
  });

  final String text;
  final double size;
  final Color? color;
  final FontWeight weight;
  final double letterSpacing;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      textAlign: textAlign,
      style: AppText.mono(
        context,
        size: size,
        color: color,
        weight: weight,
        letterSpacing: letterSpacing,
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.action,
    this.onAction,
  });

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Expanded(
          child: Text(
            title,
            style: AppText.ui(
              context,
              size: 19,
              weight: FontWeight.w700,
              letterSpacing: -0.4,
            ),
          ),
        ),
        if (action != null)
          GestureDetector(
            onTap: onAction,
            child: Text(
              action!,
              style: AppText.ui(
                context,
                size: 13,
                weight: FontWeight.w700,
                color: scheme.primary,
              ).copyWith(decoration: TextDecoration.underline),
            ),
          ),
      ],
    );
  }
}

class StatusChip extends StatelessWidget {
  const StatusChip({
    super.key,
    required this.label,
    required this.verified,
  });

  final String label;
  final bool verified;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: verified ? scheme.primaryContainer : scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            verified ? Icons.verified_rounded : Icons.help_outline_rounded,
            size: 12,
            color: verified ? scheme.onPrimaryContainer : scheme.onSurfaceVariant,
          ),
          const SizedBox(width: 4),
          Text(
            label.toUpperCase(),
            style: AppText.mono(
              context,
              size: 8,
              color: verified ? scheme.onPrimaryContainer : scheme.onSurfaceVariant,
              weight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}

class VerificationBanner extends StatelessWidget {
  const VerificationBanner({
    super.key,
    required this.text,
    this.trailing,
  });

  final String text;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(Icons.verified_rounded, size: 16, color: scheme.onPrimaryContainer),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: AppText.ui(
                context,
                size: 11.5,
                weight: FontWeight.w500,
                color: scheme.onPrimaryContainer,
                height: 1.35,
              ),
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 8),
            Text(
              trailing!,
              style: AppText.mono(
                context,
                size: 8,
                color: scheme.onPrimaryContainer.withValues(alpha: 0.7),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class SheetHandle extends StatelessWidget {
  const SheetHandle({super.key, this.width = 46, this.color});

  final double width;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: width,
        height: 4,
        decoration: BoxDecoration(
          color: color ?? Theme.of(context).colorScheme.outlineVariant,
          borderRadius: BorderRadius.circular(99),
        ),
      ),
    );
  }
}

void showAppToast(BuildContext context, String message) {
  final scheme = Theme.of(context).colorScheme;
  final width = MediaQuery.sizeOf(context).width;
  final horizontal = width > 520 ? (width - 360) / 2 : 16.0;
  final messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();
  messenger.showSnackBar(
    SnackBar(
      duration: const Duration(milliseconds: 2200),
      backgroundColor: scheme.inverseSurface,
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.only(left: horizontal, right: horizontal, bottom: 92),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      content: Text(
        message,
        textAlign: TextAlign.center,
        style: AppText.ui(
          context,
          size: 12,
          weight: FontWeight.w700,
          color: scheme.onInverseSurface,
        ),
      ),
    ),
  );
}
