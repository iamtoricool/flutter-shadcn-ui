import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:maplibre/maplibre.dart';
import 'package:shadcn_ui/src/theme/theme.dart';
import 'package:shadcn_ui/src/utils/border.dart';

/// Controller for map popups.
class ShadMapPopupController extends ChangeNotifier {
  final List<_ShadMapPopupContentState> _popups = [];

  void _register(_ShadMapPopupContentState popup) {
    _popups.add(popup);
  }

  void _unregister(_ShadMapPopupContentState popup) {
    _popups.remove(popup);
  }

  /// Close all open popups.
  void closeAll() {
    for (final popup in List<_ShadMapPopupContentState>.from(_popups)) {
      popup.close();
    }
  }

  /// Close the topmost popup.
  void closeLast() {
    if (_popups.isNotEmpty) {
      _popups.last.close();
    }
  }
}

/// A popup content widget that appears anchored to a geographic point.
///
/// This widget is designed to be used as a child of a [Marker] within a
/// [WidgetLayer]. It displays the popup content above the marker location.
///
/// Example:
/// ```dart
/// WidgetLayer(
///   markers: [
///     Marker(
///       point: Geographic(lon: -0.09, lat: 51.5),
///       size: const Size(200, 100),
///       alignment: Alignment.bottomCenter,
///       child: ShadMapPopupContent(
///         child: Text('Hello from popup!'),
///       ),
///     ),
///   ],
/// )
/// ```
class ShadMapPopupContent extends StatefulWidget {
  const ShadMapPopupContent({
    super.key,
    required this.child,
    this.controller,
    this.visible = true,
    this.onClose,
    this.closeOnTapOutside = true,
    this.backgroundColor,
    this.radius,
    this.border,
    this.shadows,
    this.padding,
    this.arrowSize,
    this.arrowColor,
  });

  /// The content of the popup.
  final Widget child;

  /// Controller for managing this popup.
  final ShadMapPopupController? controller;

  /// Whether the popup is initially visible.
  final bool visible;

  /// Callback when the popup is closed.
  final VoidCallback? onClose;

  /// Whether to close the popup when tapping outside.
  final bool closeOnTapOutside;

  /// Background color of the popup.
  final Color? backgroundColor;

  /// Border radius of the popup.
  final BorderRadius? radius;

  /// Border of the popup.
  final ShadBorder? border;

  /// Shadows of the popup.
  final List<BoxShadow>? shadows;

  /// Padding inside the popup.
  final EdgeInsetsGeometry? padding;

  /// Size of the arrow pointing to the marker.
  final Size? arrowSize;

  /// Color of the arrow.
  final Color? arrowColor;

  @override
  State<ShadMapPopupContent> createState() => _ShadMapPopupContentState();
}

class _ShadMapPopupContentState extends State<ShadMapPopupContent> {
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    _isVisible = widget.visible;
    widget.controller?._register(this);
  }

  @override
  void didUpdateWidget(covariant ShadMapPopupContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.visible != oldWidget.visible) {
      setState(() => _isVisible = widget.visible);
    }
  }

  @override
  void dispose() {
    widget.controller?._unregister(this);
    super.dispose();
  }

  void close() {
    if (mounted) {
      setState(() => _isVisible = false);
    }
    widget.onClose?.call();
  }

  void _handleTapOutside() {
    if (widget.closeOnTapOutside) {
      close();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final popupTheme = theme.mapPopupTheme;

    final effectiveBackgroundColor =
        widget.backgroundColor ??
        popupTheme.backgroundColor ??
        theme.colorScheme.popover;

    final effectiveRadius =
        widget.radius ?? popupTheme.radius ?? theme.radius;

    final effectiveBorder =
        widget.border ??
        popupTheme.border ??
        ShadBorder.all(
          color: theme.colorScheme.border,
          width: 1,
        );

    final effectiveShadows =
        widget.shadows ??
        popupTheme.shadows ??
        const [
          BoxShadow(
            color: Color(0x1F000000),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ];

    final effectivePadding =
        widget.padding ?? popupTheme.padding ?? const EdgeInsets.all(16);

    final effectiveArrowSize =
        widget.arrowSize ?? popupTheme.arrowSize ?? const Size(16, 8);

    final effectiveArrowColor =
        widget.arrowColor ?? popupTheme.arrowColor ?? effectiveBackgroundColor;

    if (!_isVisible) {
      return const SizedBox.shrink();
    }

    return GestureDetector(
      onTap: _handleTapOutside,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Arrow pointing up to marker
          CustomPaint(
            size: effectiveArrowSize,
            painter: _ArrowPainter(
              color: effectiveArrowColor,
              direction: ArrowDirection.up,
            ),
          ),
          Container(
            padding: effectivePadding,
            decoration: BoxDecoration(
              color: effectiveBackgroundColor,
              borderRadius: effectiveRadius,
              border: effectiveBorder.toBorder(),
              boxShadow: effectiveShadows,
            ),
            child: DefaultTextStyle(
              style: theme.textTheme.muted.copyWith(
                color: theme.colorScheme.popoverForeground,
              ),
              child: widget.child,
            ),
          ),
        ],
      ),
    );
  }
}

enum ArrowDirection { up, down, left, right }

class _ArrowPainter extends CustomPainter {
  const _ArrowPainter({required this.color, required this.direction});

  final Color color;
  final ArrowDirection direction;

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = color
          ..style = PaintingStyle.fill;

    final path = ui.Path();

    switch (direction) {
      case ArrowDirection.up:
        path
          ..moveTo(0, size.height)
          ..lineTo(size.width / 2, 0)
          ..lineTo(size.width, size.height)
          ..close();
      case ArrowDirection.down:
        path
          ..moveTo(0, 0)
          ..lineTo(size.width / 2, size.height)
          ..lineTo(size.width, 0)
          ..close();
      case ArrowDirection.left:
        path
          ..moveTo(size.width, 0)
          ..lineTo(0, size.height / 2)
          ..lineTo(size.width, size.height)
          ..close();
      case ArrowDirection.right:
        path
          ..moveTo(0, 0)
          ..lineTo(size.width, size.height / 2)
          ..lineTo(0, size.height)
          ..close();
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
