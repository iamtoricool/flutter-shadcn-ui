import 'package:flutter/widgets.dart';
import 'package:theme_extensions_builder_annotation/theme_extensions_builder_annotation.dart';

part 'route.g.theme.dart';

/// Theme data for ShadMapRoute.
@themeGen
@immutable
class ShadMapRouteTheme with _$ShadMapRouteTheme {
  const ShadMapRouteTheme({
    bool canMerge = true,
    this.lineColor,
    this.lineWidth,
    this.lineOpacity,
    this.lineGapWidth,
    this.lineOffset,
    this.lineBlur,
    this.linePattern,
    this.lineJoin,
  }) : _canMerge = canMerge;

  @ignore
  final bool _canMerge;

  @override
  bool get canMerge => _canMerge;

  /// Color of the route line (hex string like '#ff0000').
  final String? lineColor;

  /// Width of the route line.
  final double? lineWidth;

  /// Opacity of the route line (0.0 - 1.0).
  final double? lineOpacity;

  /// Width of the gap between lines in a line-gap fill.
  final double? lineGapWidth;

  /// Offset of the line from its actual position.
  final double? lineOffset;

  /// Blur amount applied to the line.
  final double? lineBlur;

  /// Name of an image pattern to use for the line.
  final String? linePattern;

  /// Line join style ('bevel', 'round', 'miter').
  final String? lineJoin;

  static ShadMapRouteTheme? lerp(
    ShadMapRouteTheme? a,
    ShadMapRouteTheme? b,
    double t,
  ) => _$ShadMapRouteTheme.lerp(a, b, t);
}
