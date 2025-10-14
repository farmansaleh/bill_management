import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_icons.dart';

/// Progressive disclosure widget for complex information
/// Shows summary by default, expands to show details on demand
class ProgressiveDisclosure extends StatefulWidget {
  final Widget summary;
  final Widget details;
  final String? title;
  final bool initiallyExpanded;
  final Duration animationDuration;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final bool showDivider;

  const ProgressiveDisclosure({
    super.key,
    required this.summary,
    required this.details,
    this.title,
    this.initiallyExpanded = false,
    this.animationDuration = const Duration(milliseconds: 300),
    this.padding,
    this.backgroundColor,
    this.showDivider = true,
  });

  @override
  State<ProgressiveDisclosure> createState() => _ProgressiveDisclosureState();
}

class _ProgressiveDisclosureState extends State<ProgressiveDisclosure>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _expandAnimation;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    
    if (widget.initiallyExpanded) {
      _isExpanded = true;
      _animationController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleExpansion() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: widget.padding,
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.circular(AppDimensions.cardBorderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.title != null) ...[
            Text(
              widget.title!,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppDimensions.spacing8),
          ],
          
          // Summary section (always visible)
          InkWell(
            onTap: _toggleExpansion,
            borderRadius: BorderRadius.circular(AppDimensions.radius8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppDimensions.padding4),
              child: Row(
                children: [
                  Expanded(child: widget.summary),
                  AnimatedRotation(
                    turns: _isExpanded ? 0.5 : 0.0,
                    duration: widget.animationDuration,
                    child: Icon(
                      Icons.expand_more,
                      size: AppDimensions.iconSize20,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Details section (animated)
          SizeTransition(
            sizeFactor: _expandAnimation,
            child: Column(
              children: [
                if (widget.showDivider) ...[
                  const SizedBox(height: AppDimensions.spacing8),
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.outline,
                  ),
                  const SizedBox(height: AppDimensions.spacing8),
                ],
                widget.details,
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Compact progressive disclosure for list items
class CompactProgressiveDisclosure extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget details;
  final IconData? icon;
  final bool initiallyExpanded;

  const CompactProgressiveDisclosure({
    super.key,
    required this.title,
    required this.subtitle,
    required this.details,
    this.icon,
    this.initiallyExpanded = false,
  });

  @override
  Widget build(BuildContext context) {
    return ProgressiveDisclosure(
      initiallyExpanded: initiallyExpanded,
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.padding12,
        vertical: AppDimensions.padding8,
      ),
      summary: Row(
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: AppDimensions.iconSize18,
              color: AppColors.primary,
            ),
            const SizedBox(width: AppDimensions.spacing8),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      details: details,
    );
  }
}

/// Section-based progressive disclosure
class SectionProgressiveDisclosure extends StatelessWidget {
  final String sectionTitle;
  final List<ProgressiveDisclosureItem> items;
  final bool initiallyExpanded;

  const SectionProgressiveDisclosure({
    super.key,
    required this.sectionTitle,
    required this.items,
    this.initiallyExpanded = false,
  });

  @override
  Widget build(BuildContext context) {
    return ProgressiveDisclosure(
      initiallyExpanded: initiallyExpanded,
      title: sectionTitle,
      summary: Row(
        children: [
          Icon(
            AppIcons.analytics,
            size: AppDimensions.iconSize20,
            color: AppColors.primary,
          ),
          const SizedBox(width: AppDimensions.spacing8),
          Text(
            '$sectionTitle (${items.length} items)',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
      details: Column(
        children: items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: AppDimensions.spacing8),
          child: ProgressiveDisclosure(
            summary: Row(
              children: [
                if (item.icon != null) ...[
                  Icon(
                    item.icon,
                    size: AppDimensions.iconSize16,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: AppDimensions.spacing6),
                ],
                Expanded(
                  child: Text(
                    item.title,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                if (item.value != null)
                  Text(
                    item.value!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
            details: item.details,
          ),
        )).toList(),
      ),
    );
  }
}

class ProgressiveDisclosureItem {
  final String title;
  final String? value;
  final IconData? icon;
  final Widget details;

  ProgressiveDisclosureItem({
    required this.title,
    this.value,
    this.icon,
    required this.details,
  });
}

/// Collapsible section widget
class CollapsibleSection extends StatefulWidget {
  final String title;
  final Widget content;
  final bool initiallyExpanded;
  final IconData? icon;
  final Color? titleColor;
  final EdgeInsetsGeometry? padding;

  const CollapsibleSection({
    super.key,
    required this.title,
    required this.content,
    this.initiallyExpanded = false,
    this.icon,
    this.titleColor,
    this.padding,
  });

  @override
  State<CollapsibleSection> createState() => _CollapsibleSectionState();
}

class _CollapsibleSectionState extends State<CollapsibleSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _expandAnimation;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _expandAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
    
    if (widget.initiallyExpanded) {
      _isExpanded = true;
      _animationController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleExpansion() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: widget.padding ?? const EdgeInsets.all(AppDimensions.padding16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: _toggleExpansion,
            borderRadius: BorderRadius.circular(AppDimensions.radius8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppDimensions.padding4),
              child: Row(
                children: [
                  if (widget.icon != null) ...[
                    Icon(
                      widget.icon,
                      size: AppDimensions.iconSize20,
                      color: widget.titleColor ?? AppColors.primary,
                    ),
                    const SizedBox(width: AppDimensions.spacing8),
                  ],
                  Expanded(
                    child: Text(
                      widget.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: widget.titleColor ?? AppColors.primary,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    turns: _isExpanded ? 0.5 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: Icon(
                      Icons.expand_more,
                      size: AppDimensions.iconSize20,
                      color: widget.titleColor ?? AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizeTransition(
            sizeFactor: _expandAnimation,
            child: Column(
              children: [
                const SizedBox(height: AppDimensions.spacing8),
                widget.content,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
