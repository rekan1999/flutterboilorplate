import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class AppCard extends StatefulWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.onTap,
    this.accentColor,
    this.enableHoverLift = true,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? accentColor;
  final bool enableHoverLift;

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final appColors = context.appColors;
    final accentColor = widget.accentColor ?? colorScheme.primary;
    final shouldAnimate = widget.enableHoverLift && widget.onTap != null;

    return MouseRegion(
      onEnter: (_) {
        if (widget.enableHoverLift) {
          setState(() => _isHovered = true);
        }
      },
      onExit: (_) {
        if (widget.enableHoverLift) {
          setState(() => _isHovered = false);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(
          0,
          shouldAnimate && _isHovered ? -6.0 : 0.0,
          0,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: <Color>[
              appColors.cardGradientStart,
              appColors.cardGradientEnd,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: _isHovered
                ? accentColor.withAlpha(130)
                : colorScheme.outlineVariant.withAlpha(85),
          ),
          boxShadow: [
            BoxShadow(
              color: appColors.cardShadow(accentColor, isHovered: _isHovered),
              blurRadius: _isHovered ? 28 : 20,
              offset: Offset(0, _isHovered ? 16 : 10),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(30),
            child: Padding(padding: widget.padding, child: widget.child),
          ),
        ),
      ),
    );
  }
}
