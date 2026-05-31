// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_element

part of 'marker.dart';

// **************************************************************************
// ThemeGenGenerator
// **************************************************************************

mixin _$ShadMapMarkerTheme {
  bool get canMerge => true;

  static ShadMapMarkerTheme? lerp(
    ShadMapMarkerTheme? a,
    ShadMapMarkerTheme? b,
    double t,
  ) {
    if (identical(a, b)) {
      return a;
    }

    if (a == null) {
      return t == 1.0 ? b : null;
    }

    if (b == null) {
      return t == 0.0 ? a : null;
    }

    return ShadMapMarkerTheme(
      size: Size.lerp(a.size, b.size, t),
      anchor: Alignment.lerp(a.anchor, b.anchor, t),
      rotate: t < 0.5 ? a.rotate : b.rotate,
      rotateAlignment: Alignment.lerp(a.rotateAlignment, b.rotateAlignment, t),
    );
  }

  ShadMapMarkerTheme copyWith({
    Size? size,
    Alignment? anchor,
    bool? rotate,
    Alignment? rotateAlignment,
  }) {
    final _this = (this as ShadMapMarkerTheme);

    return ShadMapMarkerTheme(
      size: size ?? _this.size,
      anchor: anchor ?? _this.anchor,
      rotate: rotate ?? _this.rotate,
      rotateAlignment: rotateAlignment ?? _this.rotateAlignment,
    );
  }

  ShadMapMarkerTheme merge(ShadMapMarkerTheme? other) {
    final _this = (this as ShadMapMarkerTheme);

    if (other == null || identical(_this, other)) {
      return _this;
    }

    if (!other.canMerge) {
      return other;
    }

    return copyWith(
      size: other.size,
      anchor: other.anchor,
      rotate: other.rotate,
      rotateAlignment: other.rotateAlignment,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other.runtimeType != runtimeType) {
      return false;
    }

    final _this = (this as ShadMapMarkerTheme);
    final _other = (other as ShadMapMarkerTheme);

    return _other.size == _this.size &&
        _other.anchor == _this.anchor &&
        _other.rotate == _this.rotate &&
        _other.rotateAlignment == _this.rotateAlignment;
  }

  @override
  int get hashCode {
    final _this = (this as ShadMapMarkerTheme);

    return Object.hash(
      runtimeType,
      _this.size,
      _this.anchor,
      _this.rotate,
      _this.rotateAlignment,
    );
  }
}
