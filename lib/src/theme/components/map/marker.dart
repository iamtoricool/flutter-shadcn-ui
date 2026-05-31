import 'package:flutter/widgets.dart';
import 'package:theme_extensions_builder_annotation/theme_extensions_builder_annotation.dart';

part 'marker.g.theme.dart';

/// Theme data for ShadMapMarker.
@themeGen
@immutable
class ShadMapMarkerTheme with _$ShadMapMarkerTheme {
  const ShadMapMarkerTheme({
    bool canMerge = true,
    this.size,
    this.anchor,
    this.rotate,
    this.rotateAlignment,
  }) : _canMerge = canMerge;

  @ignore
  final bool _canMerge;

  @override
  bool get canMerge => _canMerge;

  /// Default size for markers.
  final Size? size;

  /// Anchor point of the marker relative to its size.
  /// (0, 0) is top-left, (1, 1) is bottom-right.
  /// Default is (0.5, 1) - bottom center (like a pin).
  final Alignment? anchor;

  /// Whether markers should rotate with the map.
  final bool? rotate;

  /// Alignment of the marker when rotated.
  final Alignment? rotateAlignment;

  static ShadMapMarkerTheme? lerp(
    ShadMapMarkerTheme? a,
    ShadMapMarkerTheme? b,
    double t,
  ) =>
      _$ShadMapMarkerTheme.lerp(a, b, t);
}
