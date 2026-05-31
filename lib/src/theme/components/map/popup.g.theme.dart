// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_element

part of 'popup.dart';

// **************************************************************************
// ThemeGenGenerator
// **************************************************************************

mixin _$ShadMapPopupTheme {
  bool get canMerge => true;

  static ShadMapPopupTheme? lerp(
    ShadMapPopupTheme? a,
    ShadMapPopupTheme? b,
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

    return ShadMapPopupTheme(
      backgroundColor: Color.lerp(a.backgroundColor, b.backgroundColor, t),
      radius: BorderRadius.lerp(a.radius, b.radius, t),
      border: ShadBorder.lerp(a.border, b.border, t),
      shadows: t < 0.5 ? a.shadows : b.shadows,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t),
      margin: EdgeInsetsGeometry.lerp(a.margin, b.margin, t),
      arrowSize: Size.lerp(a.arrowSize, b.arrowSize, t),
      arrowColor: Color.lerp(a.arrowColor, b.arrowColor, t),
      maxWidth: lerpDouble$(a.maxWidth, b.maxWidth, t),
      minWidth: lerpDouble$(a.minWidth, b.minWidth, t),
    );
  }

  ShadMapPopupTheme copyWith({
    Color? backgroundColor,
    BorderRadius? radius,
    ShadBorder? border,
    List<BoxShadow>? shadows,
    EdgeInsetsGeometry? padding,
    EdgeInsetsGeometry? margin,
    Size? arrowSize,
    Color? arrowColor,
    double? maxWidth,
    double? minWidth,
  }) {
    final _this = (this as ShadMapPopupTheme);

    return ShadMapPopupTheme(
      backgroundColor: backgroundColor ?? _this.backgroundColor,
      radius: radius ?? _this.radius,
      border: border ?? _this.border,
      shadows: shadows ?? _this.shadows,
      padding: padding ?? _this.padding,
      margin: margin ?? _this.margin,
      arrowSize: arrowSize ?? _this.arrowSize,
      arrowColor: arrowColor ?? _this.arrowColor,
      maxWidth: maxWidth ?? _this.maxWidth,
      minWidth: minWidth ?? _this.minWidth,
    );
  }

  ShadMapPopupTheme merge(ShadMapPopupTheme? other) {
    final _this = (this as ShadMapPopupTheme);

    if (other == null || identical(_this, other)) {
      return _this;
    }

    if (!other.canMerge) {
      return other;
    }

    return copyWith(
      backgroundColor: other.backgroundColor,
      radius: other.radius,
      border: _this.border?.merge(other.border) ?? other.border,
      shadows: other.shadows,
      padding: other.padding,
      margin: other.margin,
      arrowSize: other.arrowSize,
      arrowColor: other.arrowColor,
      maxWidth: other.maxWidth,
      minWidth: other.minWidth,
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

    final _this = (this as ShadMapPopupTheme);
    final _other = (other as ShadMapPopupTheme);

    return _other.backgroundColor == _this.backgroundColor &&
        _other.radius == _this.radius &&
        _other.border == _this.border &&
        _other.shadows == _this.shadows &&
        _other.padding == _this.padding &&
        _other.margin == _this.margin &&
        _other.arrowSize == _this.arrowSize &&
        _other.arrowColor == _this.arrowColor &&
        _other.maxWidth == _this.maxWidth &&
        _other.minWidth == _this.minWidth;
  }

  @override
  int get hashCode {
    final _this = (this as ShadMapPopupTheme);

    return Object.hash(
      runtimeType,
      _this.backgroundColor,
      _this.radius,
      _this.border,
      _this.shadows,
      _this.padding,
      _this.margin,
      _this.arrowSize,
      _this.arrowColor,
      _this.maxWidth,
      _this.minWidth,
    );
  }
}
