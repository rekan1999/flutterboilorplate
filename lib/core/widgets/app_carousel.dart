import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class AppCarousel extends StatefulWidget {
  const AppCarousel({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.height = 220,
    this.initialPage = 0,
    this.viewportFraction = 1,
    this.itemSpacing = 0,
    this.borderRadius = 28,
    this.enableDepthEffect = true,
    this.sideItemScale = 0.98,
    this.sideItemOpacity = 0.9,
    this.sideItemVerticalOffset = 10,
    this.padEnds = true,
    this.showIndicators = true,
    this.showControls = false,
    this.autoPlay = false,
    this.autoPlayInterval = const Duration(seconds: 4),
    this.autoPlayAnimationDuration = const Duration(milliseconds: 360),
    this.autoPlayCurve = Curves.easeOutCubic,
    this.physics,
    this.onPageChanged,
  }) : assert(itemCount > 0),
       assert(viewportFraction > 0 && viewportFraction <= 1),
       assert(initialPage >= 0),
       assert(itemSpacing >= 0),
       assert(borderRadius >= 0);

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final double height;
  final int initialPage;
  final double viewportFraction;
  final double itemSpacing;
  final double borderRadius;
  final bool enableDepthEffect;
  final double sideItemScale;
  final double sideItemOpacity;
  final double sideItemVerticalOffset;
  final bool padEnds;
  final bool showIndicators;
  final bool showControls;
  final bool autoPlay;
  final Duration autoPlayInterval;
  final Duration autoPlayAnimationDuration;
  final Curve autoPlayCurve;
  final ScrollPhysics? physics;
  final ValueChanged<int>? onPageChanged;

  @override
  State<AppCarousel> createState() => _AppCarouselState();
}

class _AppCarouselState extends State<AppCarousel> {
  late PageController _controller;
  Timer? _autoPlayTimer;
  late int _currentPage;

  bool get _hasMultipleItems => widget.itemCount > 1;

  @override
  void initState() {
    super.initState();
    _currentPage = _clampPage(widget.initialPage);
    _controller = PageController(
      initialPage: _currentPage,
      viewportFraction: widget.viewportFraction,
    );
    _configureAutoPlay();
  }

  @override
  void didUpdateWidget(covariant AppCarousel oldWidget) {
    super.didUpdateWidget(oldWidget);

    final clampedPage = _clampPage(_currentPage);
    final needsNewController =
        oldWidget.viewportFraction != widget.viewportFraction;

    if (needsNewController) {
      final oldController = _controller;
      _controller = PageController(
        initialPage: clampedPage,
        viewportFraction: widget.viewportFraction,
      );
      oldController.dispose();
      _scheduleJumpToCurrentPage();
    }

    if (_currentPage != clampedPage) {
      _currentPage = clampedPage;
      _scheduleJumpToCurrentPage();
    }

    if (oldWidget.autoPlay != widget.autoPlay ||
        oldWidget.autoPlayInterval != widget.autoPlayInterval ||
        oldWidget.itemCount != widget.itemCount) {
      _configureAutoPlay();
    }
  }

  @override
  void dispose() {
    _autoPlayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final indicatorInset = widget.showIndicators && _hasMultipleItems
        ? 30.0
        : 0.0;
    final controlBorderColor = colorScheme.outlineVariant.withAlpha(110);
    final controlShadowColor = Color.alphaBlend(
      colorScheme.primary.withAlpha(18),
      colorScheme.shadow.withAlpha(20),
    );

    return SizedBox(
      height: widget.height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: indicatorInset),
            child: NotificationListener<ScrollNotification>(
              onNotification: _handleScrollNotification,
              child: PageView.builder(
                controller: _controller,
                padEnds: widget.padEnds,
                physics:
                    widget.physics ??
                    (_hasMultipleItems
                        ? const BouncingScrollPhysics()
                        : const NeverScrollableScrollPhysics()),
                itemCount: widget.itemCount,
                onPageChanged: _handlePageChanged,
                itemBuilder: _buildCarouselItem,
              ),
            ),
          ),
          if (widget.showControls && _hasMultipleItems) ...[
            Positioned(
              left: 8,
              top: 0,
              bottom: indicatorInset,
              child: Center(
                child: _CarouselControlButton(
                  icon: Icons.arrow_back_rounded,
                  // backgroundColor: controlBackground,
                  borderColor: controlBorderColor,
                  foregroundColor: colorScheme.onSurface,
                  shadowColor: controlShadowColor,
                  onPressed: () => _goToPage(_currentPage - 1),
                ),
              ),
            ),
            Positioned(
              right: 8,
              top: 0,
              bottom: indicatorInset,
              child: Center(
                child: _CarouselControlButton(
                  icon: Icons.arrow_forward_rounded,
                  // backgroundColor: controlBackground,
                  borderColor: controlBorderColor,
                  foregroundColor: colorScheme.onSurface,
                  shadowColor: controlShadowColor,
                  onPressed: () => _goToPage(_currentPage + 1),
                ),
              ),
            ),
          ],
          if (widget.showIndicators && _hasMultipleItems)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Center(
                child: _CarouselIndicators(
                  count: widget.itemCount,
                  currentIndex: _currentPage,
                  activeColor: colorScheme.primary,
                  inactiveColor: colorScheme.outlineVariant,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCarouselItem(BuildContext context, int index) {
    final colorScheme = context.colorScheme;
    final child = widget.itemBuilder(context, index);
    final borderRadius = BorderRadius.circular(widget.borderRadius);

    return AnimatedBuilder(
      animation: _controller,
      child: child,
      builder: (context, child) {
        final currentPage = _controller.hasClients
            ? (_controller.page ?? _currentPage.toDouble())
            : _currentPage.toDouble();
        final distance = (currentPage - index).abs().clamp(0.0, 1.0);
        final emphasis = Curves.easeOutCubic.transform(1 - distance);
        final scale = ui.lerpDouble(widget.sideItemScale, 1, emphasis)!;
        final opacity = ui.lerpDouble(widget.sideItemOpacity, 1, emphasis)!;
        final verticalOffset = ui.lerpDouble(
          widget.sideItemVerticalOffset,
          0,
          emphasis,
        )!;
        final shadowColor = Color.alphaBlend(
          colorScheme.primary.withAlpha(
            ui.lerpDouble(10, 20, emphasis)!.round(),
          ),
          colorScheme.shadow.withAlpha(ui.lerpDouble(8, 18, emphasis)!.round()),
        );
        final shell = AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            boxShadow: [
              BoxShadow(
                color: shadowColor,
                blurRadius: ui.lerpDouble(16, 28, emphasis)!,
                offset: Offset(0, ui.lerpDouble(10, 18, emphasis)!),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: borderRadius,
            child: Stack(
              fit: StackFit.expand,
              children: [
                child!,
                Positioned.fill(
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.white.withAlpha(
                              ui.lerpDouble(28, 54, emphasis)!.round(),
                            ),
                            Colors.transparent,
                            Colors.black.withAlpha(
                              ui.lerpDouble(10, 22, 1 - emphasis)!.round(),
                            ),
                          ],
                          stops: const [0, 0.38, 1],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );

        final framedChild = Padding(
          padding: EdgeInsets.symmetric(horizontal: widget.itemSpacing / 2),
          child: shell,
        );

        if (!widget.enableDepthEffect || !_hasMultipleItems) {
          return framedChild;
        }

        return Transform.translate(
          offset: Offset(0, verticalOffset),
          child: Opacity(
            opacity: opacity,
            child: Transform.scale(scale: scale, child: framedChild),
          ),
        );
      },
    );
  }

  bool _handleScrollNotification(ScrollNotification notification) {
    if (!widget.autoPlay || !_hasMultipleItems) {
      return false;
    }

    if (notification is ScrollStartNotification &&
        notification.dragDetails != null) {
      _autoPlayTimer?.cancel();
    }

    if (notification is ScrollEndNotification) {
      _configureAutoPlay();
    }

    return false;
  }

  void _handlePageChanged(int page) {
    if (_currentPage == page) {
      return;
    }

    setState(() => _currentPage = page);
    widget.onPageChanged?.call(page);
  }

  void _configureAutoPlay() {
    _autoPlayTimer?.cancel();
    if (!widget.autoPlay || !_hasMultipleItems) {
      return;
    }

    _autoPlayTimer = Timer.periodic(widget.autoPlayInterval, (_) {
      _goToPage(_currentPage + 1);
    });
  }

  Future<void> _goToPage(int page) async {
    if (!_controller.hasClients || !_hasMultipleItems) {
      return;
    }

    final targetPage = page >= 0
        ? page % widget.itemCount
        : (widget.itemCount + (page % widget.itemCount)) % widget.itemCount;

    await _controller.animateToPage(
      targetPage,
      duration: widget.autoPlayAnimationDuration,
      curve: widget.autoPlayCurve,
    );
  }

  int _clampPage(int page) {
    return page.clamp(0, widget.itemCount - 1).toInt();
  }

  void _scheduleJumpToCurrentPage() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_controller.hasClients) {
        return;
      }

      _controller.jumpToPage(_currentPage);
    });
  }
}

class _CarouselControlButton extends StatelessWidget {
  const _CarouselControlButton({
    required this.icon,
    // required this.backgroundColor,
    required this.borderColor,
    required this.foregroundColor,
    required this.shadowColor,
    required this.onPressed,
  });

  final IconData icon;
  // final Color backgroundColor;
  final Color borderColor;
  final Color foregroundColor;
  final Color shadowColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipOval(
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onPressed,
              child: Ink(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: borderColor),
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withAlpha(55),
                      Colors.white.withAlpha(55),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Icon(icon, color: foregroundColor, size: 20),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CarouselIndicators extends StatelessWidget {
  const _CarouselIndicators({
    required this.count,
    required this.currentIndex,
    required this.activeColor,
    required this.inactiveColor,
  });

  final int count;
  final int currentIndex;
  final Color activeColor;
  final Color inactiveColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List<Widget>.generate(count, (index) {
          final isActive = index == currentIndex;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            width: isActive ? 24 : 8,
            height: 8,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: isActive ? activeColor : inactiveColor.withAlpha(160),
              borderRadius: BorderRadius.circular(999),
              boxShadow: isActive
                  ? [
                      BoxShadow(
                        color: activeColor.withAlpha(54),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
          );
        }),
      ),
    );
  }
}
