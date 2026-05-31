// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_element

part of 'controls.dart';

// **************************************************************************
// ThemeGenGenerator
// **************************************************************************

mixin _$ShadMapControlsTheme {
  bool get canMerge => true;

  static ShadMapControlsTheme? lerp(
    ShadMapControlsTheme? a,
    ShadMapControlsTheme? b,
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

    return ShadMapControlsTheme(
      buttonTheme: ShadButtonTheme.lerp(a.buttonTheme, b.buttonTheme, t),
      backgroundColor: Color.lerp(a.backgroundColor, b.backgroundColor, t),
      foregroundColor: Color.lerp(a.foregroundColor, b.foregroundColor, t),
      iconSize: lerpDouble$(a.iconSize, b.iconSize, t),
      borderRadius: BorderRadius.lerp(a.borderRadius, b.borderRadius, t),
      spacing: lerpDouble$(a.spacing, b.spacing, t),
      padding: EdgeInsetsGeometry.lerp(a.padding, b.padding, t),
      runSpacing: lerpDouble$(a.runSpacing, b.runSpacing, t),
    );
  }

  ShadMapControlsTheme copyWith({
    ShadButtonTheme? buttonTheme,
    Color? backgroundColor,
    Color? foregroundColor,
    double? iconSize,
    BorderRadius? borderRadius,
    double? spacing,
    EdgeInsetsGeometry? padding,
    double? runSpacing,
  }) {
    final _this = (this as ShadMapControlsTheme);

    return ShadMapControlsTheme(
      buttonTheme: buttonTheme ?? _this.buttonTheme,
      backgroundColor: backgroundColor ?? _this.backgroundColor,
      foregroundColor: foregroundColor ?? _this.foregroundColor,
      iconSize: iconSize ?? _this.iconSize,
      borderRadius: borderRadius ?? _this.borderRadius,
      spacing: spacing ?? _this.spacing,
      padding: padding ?? _this.padding,
      runSpacing: runSpacing ?? _this.runSpacing,
    );
  }

  ShadMapControlsTheme merge(ShadMapControlsTheme? other) {
    final _this = (this as ShadMapControlsTheme);

    if (other == null || identical(_this, other)) {
      return _this;
    }

    if (!other.canMerge) {
      return other;
    }

    return copyWith(
      buttonTheme:
          _this.buttonTheme?.merge(other.buttonTheme) ?? other.buttonTheme,
      backgroundColor: other.backgroundColor,
      foregroundColor: other.foregroundColor,
      iconSize: other.iconSize,
      borderRadius: other.borderRadius,
      spacing: other.spacing,
      padding: other.padding,
      runSpacing: other.runSpacing,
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

    final _this = (this as ShadMapControlsTheme);
    final _other = (other as ShadMapControlsTheme);

    return _other.buttonTheme == _this.buttonTheme &&
        _other.backgroundColor == _this.backgroundColor &&
        _other.foregroundColor == _this.foregroundColor &&
        _other.iconSize == _this.iconSize &&
        _other.borderRadius == _this.borderRadius &&
        _other.spacing == _this.spacing &&
        _other.padding == _this.padding &&
        _other.runSpacing == _this.runSpacing;
  }

  @override
  int get hashCode {
    final _this = (this as ShadMapControlsTheme);

    return Object.hash(
      runtimeType,
      _this.buttonTheme,
      _this.backgroundColor,
      _this.foregroundColor,
      _this.iconSize,
      _this.borderRadius,
      _this.spacing,
      _this.padding,
      _this.runSpacing,
    );
  }
}
