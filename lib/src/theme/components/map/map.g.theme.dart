// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_element

part of 'map.dart';

// **************************************************************************
// ThemeGenGenerator
// **************************************************************************

mixin _$ShadMapTheme {
  bool get canMerge => true;

  static ShadMapTheme? lerp(ShadMapTheme? a, ShadMapTheme? b, double t) {
    if (identical(a, b)) {
      return a;
    }

    if (a == null) {
      return t == 1.0 ? b : null;
    }

    if (b == null) {
      return t == 0.0 ? a : null;
    }

    return ShadMapTheme(
      backgroundColor: Color.lerp(a.backgroundColor, b.backgroundColor, t),
      lightStyleUrl: t < 0.5 ? a.lightStyleUrl : b.lightStyleUrl,
      darkStyleUrl: t < 0.5 ? a.darkStyleUrl : b.darkStyleUrl,
      minZoom: lerpDouble$(a.minZoom, b.minZoom, t),
      maxZoom: lerpDouble$(a.maxZoom, b.maxZoom, t),
      loadingWidget: t < 0.5 ? a.loadingWidget : b.loadingWidget,
      radius: BorderRadius.lerp(a.radius, b.radius, t),
      border: ShadBorder.lerp(a.border, b.border, t),
      shadows: t < 0.5 ? a.shadows : b.shadows,
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t),
    );
  }

  ShadMapTheme copyWith({
    Color? backgroundColor,
    String? lightStyleUrl,
    String? darkStyleUrl,
    double? minZoom,
    double? maxZoom,
    Widget? loadingWidget,
    BorderRadius? radius,
    ShadBorder? border,
    List<BoxShadow>? shadows,
    EdgeInsetsGeometry? padding,
  }) {
    final _this = (this as ShadMapTheme);

    return ShadMapTheme(
      backgroundColor: backgroundColor ?? _this.backgroundColor,
      lightStyleUrl: lightStyleUrl ?? _this.lightStyleUrl,
      darkStyleUrl: darkStyleUrl ?? _this.darkStyleUrl,
      minZoom: minZoom ?? _this.minZoom,
      maxZoom: maxZoom ?? _this.maxZoom,
      loadingWidget: loadingWidget ?? _this.loadingWidget,
      radius: radius ?? _this.radius,
      border: border ?? _this.border,
      shadows: shadows ?? _this.shadows,
      padding: padding ?? _this.padding,
    );
  }

  ShadMapTheme merge(ShadMapTheme? other) {
    final _this = (this as ShadMapTheme);

    if (other == null || identical(_this, other)) {
      return _this;
    }

    if (!other.canMerge) {
      return other;
    }

    return copyWith(
      backgroundColor: other.backgroundColor,
      lightStyleUrl: other.lightStyleUrl,
      darkStyleUrl: other.darkStyleUrl,
      minZoom: other.minZoom,
      maxZoom: other.maxZoom,
      loadingWidget: other.loadingWidget,
      radius: other.radius,
      border: _this.border?.merge(other.border) ?? other.border,
      shadows: other.shadows,
      padding: other.padding,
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

    final _this = (this as ShadMapTheme);
    final _other = (other as ShadMapTheme);

    return _other.backgroundColor == _this.backgroundColor &&
        _other.lightStyleUrl == _this.lightStyleUrl &&
        _other.darkStyleUrl == _this.darkStyleUrl &&
        _other.minZoom == _this.minZoom &&
        _other.maxZoom == _this.maxZoom &&
        _other.loadingWidget == _this.loadingWidget &&
        _other.radius == _this.radius &&
        _other.border == _this.border &&
        _other.shadows == _this.shadows &&
        _other.padding == _this.padding;
  }

  @override
  int get hashCode {
    final _this = (this as ShadMapTheme);

    return Object.hash(
      runtimeType,
      _this.backgroundColor,
      _this.lightStyleUrl,
      _this.darkStyleUrl,
      _this.minZoom,
      _this.maxZoom,
      _this.loadingWidget,
      _this.radius,
      _this.border,
      _this.shadows,
      _this.padding,
    );
  }
}
