// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_element

part of 'route.dart';

// **************************************************************************
// ThemeGenGenerator
// **************************************************************************

mixin _$ShadMapRouteTheme {
  bool get canMerge => true;

  static ShadMapRouteTheme? lerp(
    ShadMapRouteTheme? a,
    ShadMapRouteTheme? b,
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

    return ShadMapRouteTheme(
      lineColor: t < 0.5 ? a.lineColor : b.lineColor,
      lineWidth: lerpDouble$(a.lineWidth, b.lineWidth, t),
      lineOpacity: lerpDouble$(a.lineOpacity, b.lineOpacity, t),
      lineGapWidth: lerpDouble$(a.lineGapWidth, b.lineGapWidth, t),
      lineOffset: lerpDouble$(a.lineOffset, b.lineOffset, t),
      lineBlur: lerpDouble$(a.lineBlur, b.lineBlur, t),
      linePattern: t < 0.5 ? a.linePattern : b.linePattern,
      lineJoin: t < 0.5 ? a.lineJoin : b.lineJoin,
    );
  }

  ShadMapRouteTheme copyWith({
    String? lineColor,
    double? lineWidth,
    double? lineOpacity,
    double? lineGapWidth,
    double? lineOffset,
    double? lineBlur,
    String? linePattern,
    String? lineJoin,
  }) {
    final _this = (this as ShadMapRouteTheme);

    return ShadMapRouteTheme(
      lineColor: lineColor ?? _this.lineColor,
      lineWidth: lineWidth ?? _this.lineWidth,
      lineOpacity: lineOpacity ?? _this.lineOpacity,
      lineGapWidth: lineGapWidth ?? _this.lineGapWidth,
      lineOffset: lineOffset ?? _this.lineOffset,
      lineBlur: lineBlur ?? _this.lineBlur,
      linePattern: linePattern ?? _this.linePattern,
      lineJoin: lineJoin ?? _this.lineJoin,
    );
  }

  ShadMapRouteTheme merge(ShadMapRouteTheme? other) {
    final _this = (this as ShadMapRouteTheme);

    if (other == null || identical(_this, other)) {
      return _this;
    }

    if (!other.canMerge) {
      return other;
    }

    return copyWith(
      lineColor: other.lineColor,
      lineWidth: other.lineWidth,
      lineOpacity: other.lineOpacity,
      lineGapWidth: other.lineGapWidth,
      lineOffset: other.lineOffset,
      lineBlur: other.lineBlur,
      linePattern: other.linePattern,
      lineJoin: other.lineJoin,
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

    final _this = (this as ShadMapRouteTheme);
    final _other = (other as ShadMapRouteTheme);

    return _other.lineColor == _this.lineColor &&
        _other.lineWidth == _this.lineWidth &&
        _other.lineOpacity == _this.lineOpacity &&
        _other.lineGapWidth == _this.lineGapWidth &&
        _other.lineOffset == _this.lineOffset &&
        _other.lineBlur == _this.lineBlur &&
        _other.linePattern == _this.linePattern &&
        _other.lineJoin == _this.lineJoin;
  }

  @override
  int get hashCode {
    final _this = (this as ShadMapRouteTheme);

    return Object.hash(
      runtimeType,
      _this.lineColor,
      _this.lineWidth,
      _this.lineOpacity,
      _this.lineGapWidth,
      _this.lineOffset,
      _this.lineBlur,
      _this.linePattern,
      _this.lineJoin,
    );
  }
}
