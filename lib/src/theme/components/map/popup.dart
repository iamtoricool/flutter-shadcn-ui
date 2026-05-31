import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/src/utils/border.dart';
import 'package:theme_extensions_builder_annotation/theme_extensions_builder_annotation.dart';

part 'popup.g.theme.dart';

/// Theme data for ShadMapPopup.
@themeGen
@immutable
class ShadMapPopupTheme with _$ShadMapPopupTheme {
  const ShadMapPopupTheme({
    bool canMerge = true,
    this.backgroundColor,
    this.radius,
    this.border,
    this.shadows,
    this.padding,
    this.margin,
    this.arrowSize,
    this.arrowColor,
    this.maxWidth,
    this.minWidth,
  }) : _canMerge = canMerge;

  @ignore
  final bool _canMerge;

  @override
  bool get canMerge => _canMerge;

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

  /// Margin around the popup (distance from marker).
  final EdgeInsetsGeometry? margin;

  /// Size of the arrow pointing to the marker.
  final Size? arrowSize;

  /// Color of the arrow.
  final Color? arrowColor;

  /// Maximum width of the popup.
  final double? maxWidth;

  /// Minimum width of the popup.
  final double? minWidth;

  static ShadMapPopupTheme? lerp(
    ShadMapPopupTheme? a,
    ShadMapPopupTheme? b,
    double t,
  ) =>
      _$ShadMapPopupTheme.lerp(a, b, t);
}
