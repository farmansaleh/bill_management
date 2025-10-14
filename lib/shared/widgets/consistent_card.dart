import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';

/// Consistent card widget system for LuxView app
/// Provides standardized card styling with proper elevation and spacing
class ConsistentCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? elevation;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;
  final bool isSelected;
  final bool isHovered;
  final bool isPressed;

  const ConsistentCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.elevation,
    this.backgroundColor,
    this.borderRadius,
    this.onTap,
    this.isSelected = false,
    this.isHovered = false,
    this.isPressed = false,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveElevation = _getEffectiveElevation();
    final effectiveBackgroundColor = _getEffectiveBackgroundColor();
    final effectiveBorderRadius = borderRadius ?? BorderRadius.circular(AppDimensions.cardBorderRadius);

    Widget cardContent = Container(
      margin: margin ?? const EdgeInsets.only(bottom: AppDimensions.cardSpacing),
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        borderRadius: effectiveBorderRadius,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: effectiveElevation * 2,
            offset: Offset(0, effectiveElevation),
          ),
        ],
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppDimensions.cardPadding),
        child: child,
      ),
    );

    if (onTap != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: effectiveBorderRadius,
          child: cardContent,
        ),
      );
    }

    return cardContent;
  }

  double _getEffectiveElevation() {
    if (isPressed) return AppDimensions.cardElevationPressed;
    if (isHovered) return AppDimensions.cardElevationHover;
    if (isSelected) return AppDimensions.cardElevationHover;
    return elevation ?? AppDimensions.cardElevation;
  }

  Color _getEffectiveBackgroundColor() {
    if (isSelected) return AppColors.primaryContainer;
    return backgroundColor ?? AppColors.surface;
  }
}

/// Compact card variant with reduced padding
class CompactCard extends ConsistentCard {
  const CompactCard({
    super.key,
    required super.child,
    super.margin,
    super.elevation,
    super.backgroundColor,
    super.borderRadius,
    super.onTap,
    super.isSelected,
    super.isHovered,
    super.isPressed,
  }) : super(
          padding: const EdgeInsets.all(AppDimensions.cardPaddingSmall),
        );
}

/// Large card variant with increased padding
class LargeCard extends ConsistentCard {
  const LargeCard({
    super.key,
    required super.child,
    super.margin,
    super.elevation,
    super.backgroundColor,
    super.borderRadius,
    super.onTap,
    super.isSelected,
    super.isHovered,
    super.isPressed,
  }) : super(
          padding: const EdgeInsets.all(AppDimensions.cardPaddingLarge),
        );
}

/// Card with no elevation (flat design)
class FlatCard extends ConsistentCard {
  const FlatCard({
    super.key,
    required super.child,
    super.padding,
    super.margin,
    super.backgroundColor,
    super.borderRadius,
    super.onTap,
    super.isSelected,
    super.isHovered,
    super.isPressed,
  }) : super(
          elevation: 0,
        );
}

/// Card with border instead of elevation
class BorderedCard extends ConsistentCard {
  const BorderedCard({
    super.key,
    required super.child,
    super.padding,
    super.margin,
    super.backgroundColor,
    super.borderRadius,
    super.onTap,
    super.isSelected,
    super.isHovered,
    super.isPressed,
  }) : super(
          elevation: 0,
        );

  @override
  Widget build(BuildContext context) {
    final effectiveBackgroundColor = _getEffectiveBackgroundColor();
    final effectiveBorderRadius = borderRadius ?? BorderRadius.circular(AppDimensions.cardBorderRadius);

    Widget cardContent = Container(
      margin: margin ?? const EdgeInsets.only(bottom: AppDimensions.cardSpacing),
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        borderRadius: effectiveBorderRadius,
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.outline,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppDimensions.cardPadding),
        child: child,
      ),
    );

    if (onTap != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: effectiveBorderRadius,
          child: cardContent,
        ),
      );
    }

    return cardContent;
  }
}

/// Specialized card for list items
class ListItemCard extends ConsistentCard {
  const ListItemCard({
    super.key,
    required super.child,
    super.onTap,
    super.isSelected,
    super.isHovered,
    super.isPressed,
  }) : super(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.padding12,
            vertical: AppDimensions.padding8,
          ),
          margin: const EdgeInsets.only(bottom: AppDimensions.cardSpacingSmall),
        );
}

/// Specialized card for action buttons
class ActionCard extends ConsistentCard {
  const ActionCard({
    super.key,
    required super.child,
    required super.onTap,
    super.isSelected,
    super.isHovered,
    super.isPressed,
  }) : super(
          padding: const EdgeInsets.all(AppDimensions.padding16),
          margin: const EdgeInsets.only(bottom: AppDimensions.cardSpacing),
        );
}

/// Specialized card for statistics/metrics
class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color? iconColor;
  final String? subtitle;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? elevation;
  final BorderRadiusGeometry? borderRadius;
  final Color? backgroundColor;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    this.iconColor,
    this.subtitle,
    this.onTap,
    this.padding = const EdgeInsets.all(AppDimensions.padding16),
    this.margin = const EdgeInsets.only(bottom: AppDimensions.cardSpacing),
    this.elevation,
    this.borderRadius,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: margin,
      elevation: elevation ?? AppDimensions.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius ?? BorderRadius.circular(AppDimensions.cardBorderRadius),
      ),
      color: backgroundColor ?? AppColors.surface,
      child: InkWell(
        onTap: onTap,
        borderRadius: (borderRadius as BorderRadius?) ?? BorderRadius.circular(AppDimensions.cardBorderRadius),
        child: Padding(
          padding: padding!,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    icon,
                    size: AppDimensions.iconSize24,
                    color: iconColor ?? AppColors.primary,
                  ),
                  const SizedBox(width: AppDimensions.spacing8),
                  Expanded(
                    child: Text(
                      title,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spacing8),
              Text(
                value,
                style: AppTextStyles.titleLarge.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.onSurface,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: AppDimensions.spacing4),
                Text(
                  subtitle!,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Card container for grouping related cards
class CardGroup extends StatelessWidget {
  final List<Widget> children;
  final String? title;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  const CardGroup({
    super.key,
    required this.children,
    this.title,
    this.padding,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(AppDimensions.padding16),
      margin: margin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(
              title!,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing12),
          ],
          ...children,
        ],
      ),
    );
  }
}
