import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/src/utils/border.dart';
import 'package:theme_extensions_builder_annotation/theme_extensions_builder_annotation.dart';

part 'map.g.theme.dart';

/// Theme data for ShadMap.
@themeGen
@immutable
class ShadMapTheme with _$ShadMapTheme {
  const ShadMapTheme({
    bool canMerge = true,
    this.backgroundColor,
    this.lightStyleUrl,
    this.darkStyleUrl,
    this.minZoom,
    this.maxZoom,
    this.loadingWidget,
    this.radius,
    this.border,
    this.shadows,
    this.padding,
  }) : _canMerge = canMerge;

  @ignore
  final bool _canMerge;

  @override
  bool get canMerge => _canMerge;

  /// The background color of the map.
  final Color? backgroundColor;

  /// Style URL for light mode.
  /// Defaults to CartoDB Positron.
  final String? lightStyleUrl;

  /// Style URL for dark mode.
  /// Defaults to CartoDB Dark Matter.
  final String? darkStyleUrl;

  /// Minimum zoom level.
  final double? minZoom;

  /// Maximum zoom level.
  final double? maxZoom;

  /// Widget to show while the map is loading.
  final Widget? loadingWidget;

  /// Border radius of the map container.
  final BorderRadius? radius;

  /// Border of the map container.
  final ShadBorder? border;

  /// Shadows of the map container.
  final List<BoxShadow>? shadows;

  /// Padding inside the map container.
  final EdgeInsetsGeometry? padding;

  static ShadMapTheme? lerp(
    ShadMapTheme? a,
    ShadMapTheme? b,
    double t,
  ) =>
      _$ShadMapTheme.lerp(a, b, t);
}
