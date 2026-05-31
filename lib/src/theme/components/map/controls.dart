import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/src/theme/components/button.dart';
import 'package:theme_extensions_builder_annotation/theme_extensions_builder_annotation.dart';

part 'controls.g.theme.dart';

/// Theme data for map controls (zoom, compass, locate, fullscreen).
@themeGen
@immutable
class ShadMapControlsTheme with _$ShadMapControlsTheme {
  const ShadMapControlsTheme({
    bool canMerge = true,
    this.buttonTheme,
    this.backgroundColor,
    this.foregroundColor,
    this.iconSize,
    this.borderRadius,
    this.spacing,
    this.padding,
    this.runSpacing,
  }) : _canMerge = canMerge;

  @ignore
  final bool _canMerge;

  @override
  bool get canMerge => _canMerge;

  /// Base button theme for controls.
  final ShadButtonTheme? buttonTheme;

  /// Background color of control buttons.
  /// Overrides buttonTheme.backgroundColor if set.
  final Color? backgroundColor;

  /// Foreground (icon) color of control buttons.
  final Color? foregroundColor;

  /// Size of control icons.
  final double? iconSize;

  /// Border radius of control buttons.
  final BorderRadius? borderRadius;

  /// Spacing between control buttons.
  final double? spacing;

  /// Padding inside control buttons.
  final EdgeInsetsGeometry? padding;

  /// Spacing between rows of controls (when wrapping).
  final double? runSpacing;

  static ShadMapControlsTheme? lerp(
    ShadMapControlsTheme? a,
    ShadMapControlsTheme? b,
    double t,
  ) =>
      _$ShadMapControlsTheme.lerp(a, b, t);
}
