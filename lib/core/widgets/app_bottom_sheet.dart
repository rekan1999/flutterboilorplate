import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

@immutable
class AppBottomSheetMotion {
  const AppBottomSheetMotion({
    this.duration = const Duration(milliseconds: 420),
    this.reverseDuration = const Duration(milliseconds: 280),
    this.curve = Curves.easeOutCubic,
    this.reverseCurve = Curves.easeInCubic,
    this.beginOffset = const Offset(0, 0.08),
    this.initialScale = 0.96,
    this.initialOpacity = 0.72,
  }) : assert(initialScale > 0 && initialScale <= 1),
       assert(initialOpacity >= 0 && initialOpacity <= 1);

  final Duration duration;
  final Duration reverseDuration;
  final Curve curve;
  final Curve reverseCurve;
  final Offset beginOffset;
  final double initialScale;
  final double initialOpacity;
}

Future<T?> showAppBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  String? title,
  String? subtitle,
  List<Widget>? headerActions,
  EdgeInsetsGeometry padding = const EdgeInsets.fromLTRB(24, 20, 24, 24),
  bool isDismissible = true,
  bool enableDrag = true,
  bool isScrollControlled = true,
  bool useRootNavigator = false,
  bool showDragHandle = true,
  bool useSafeArea = true,
  double maxWidth = 720,
  double maxHeightFactor = 0.92,
  Color? accentColor,
  Color? backgroundColor,
  Color? barrierColor,
  AppBottomSheetMotion motion = const AppBottomSheetMotion(),
}) {
  assert(maxWidth > 0);
  assert(maxHeightFactor > 0 && maxHeightFactor <= 1);

  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: useRootNavigator,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    isScrollControlled: isScrollControlled,
    useSafeArea: false,
    backgroundColor: Colors.transparent,
    barrierColor: barrierColor ?? Colors.black.withAlpha(96),
    sheetAnimationStyle: AnimationStyle(
      duration: motion.duration,
      reverseDuration: motion.reverseDuration,
    ),
    builder: (sheetContext) {
      final mediaQuery = MediaQuery.of(sheetContext);
      final bottomPadding = useSafeArea ? mediaQuery.padding.bottom : 0.0;
      final routeAnimation = ModalRoute.of(sheetContext)?.animation;

      return AnimatedPadding(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          16 + bottomPadding + mediaQuery.viewInsets.bottom,
        ),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: maxWidth,
              maxHeight: mediaQuery.size.height * maxHeightFactor,
            ),
            child: _AppBottomSheetTransition(
              animation: routeAnimation,
              motion: motion,
              child: AppBottomSheet(
                title: title,
                subtitle: subtitle,
                headerActions: headerActions,
                showDragHandle: showDragHandle,
                padding: padding,
                accentColor: accentColor,
                backgroundColor: backgroundColor,
                child: builder(sheetContext),
              ),
            ),
          ),
        ),
      );
    },
  );
}

class _AppBottomSheetTransition extends StatelessWidget {
  const _AppBottomSheetTransition({
    required this.animation,
    required this.motion,
    required this.child,
  });

  final Animation<double>? animation;
  final AppBottomSheetMotion motion;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final parentAnimation = animation;
    if (parentAnimation == null) {
      return child;
    }

    final curvedAnimation = CurvedAnimation(
      parent: parentAnimation,
      curve: motion.curve,
      reverseCurve: motion.reverseCurve,
    );

    return FadeTransition(
      opacity: Tween<double>(
        begin: motion.initialOpacity,
        end: 1,
      ).animate(curvedAnimation),
      child: SlideTransition(
        position: Tween<Offset>(
          begin: motion.beginOffset,
          end: Offset.zero,
        ).animate(curvedAnimation),
        child: ScaleTransition(
          scale: Tween<double>(
            begin: motion.initialScale,
            end: 1,
          ).animate(curvedAnimation),
          alignment: Alignment.bottomCenter,
          child: child,
        ),
      ),
    );
  }
}

class AppBottomSheet extends StatelessWidget {
  const AppBottomSheet({
    super.key,
    required this.child,
    this.title,
    this.subtitle,
    this.headerActions,
    this.padding = const EdgeInsets.fromLTRB(24, 20, 24, 24),
    this.showDragHandle = true,
    this.accentColor,
    this.backgroundColor,
  });

  final Widget child;
  final String? title;
  final String? subtitle;
  final List<Widget>? headerActions;
  final EdgeInsetsGeometry padding;
  final bool showDragHandle;
  final Color? accentColor;
  final Color? backgroundColor;

  bool get _hasHeader {
    return title != null ||
        subtitle != null ||
        (headerActions != null && headerActions!.isNotEmpty);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = context.colorScheme;
    final appColors = context.appColors;
    final resolvedAccent = accentColor ?? colorScheme.primary;
    final resolvedBackground =
        backgroundColor ??
        Color.alphaBlend(
          colorScheme.surface.withAlpha(244),
          appColors.cardGradientEnd,
        );

    return Material(
      color: Colors.transparent,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              resolvedBackground,
              Color.alphaBlend(
                colorScheme.surfaceContainerHighest.withAlpha(185),
                appColors.cardGradientStart,
              ),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: resolvedAccent.withAlpha(36)),
          boxShadow: [
            BoxShadow(
              color: appColors.cardShadow(resolvedAccent, isHovered: false),
              blurRadius: 30,
              offset: const Offset(0, -8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(32),
          child: SingleChildScrollView(
            child: Padding(
              padding: padding,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showDragHandle) ...[
                    Center(
                      child: Container(
                        width: 46,
                        height: 5,
                        decoration: BoxDecoration(
                          color: colorScheme.outlineVariant.withAlpha(180),
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                  ],
                  if (_hasHeader) ...[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (title != null || subtitle != null)
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (title != null)
                                  Text(
                                    title!,
                                    style: theme.textTheme.headlineSmall
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                if (subtitle != null) ...[
                                  if (title != null) const SizedBox(height: 6),
                                  Text(
                                    subtitle!,
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        if (headerActions != null && headerActions!.isNotEmpty)
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: headerActions!,
                          ),
                      ],
                    ),
                    const SizedBox(height: 20),
                  ],
                  child,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
