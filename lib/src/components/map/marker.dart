import 'package:flutter/widgets.dart';
import 'package:shadcn_ui/src/components/map/map.dart';

/// A marker widget for [ShadMap].
///
/// Wraps a [Marker] from maplibre package with shadcn/ui styling.
/// Use this within a [WidgetLayer] as a child of [ShadMap] to display markers.
///
/// Example:
/// ```dart
/// ShadMap(
///   children: [
///     WidgetLayer(
///       markers: [
///         Marker(
///           point: Geographic(lon: -0.09, lat: 51.5),
///           size: Size(40, 40),
///           child: Icon(Icons.location_pin),
///         ),
///       ],
///     ),
///   ],
/// )
/// ```
class ShadMapMarker extends StatelessWidget {
  const ShadMapMarker({
    super.key,
    required this.position,
    this.child,
    this.size = const Size(40, 40),
    this.alignment = Alignment.center,
    this.onTap,
    this.onLongPress,
  });

  /// The geographic position of this marker.
  final Geographic position;

  /// The widget to display as the marker.
  final Widget? child;

  /// Size of the marker.
  final Size size;

  /// Alignment of the marker relative to the position.
  final Alignment alignment;

  /// Callback when the marker is tapped.
  final VoidCallback? onTap;

  /// Callback when the marker is long-pressed.
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final effectiveChild = child ?? const SizedBox.shrink();

    if (onTap != null || onLongPress != null) {
      return GestureDetector(
        onTap: onTap,
        onLongPress: onLongPress,
        child: effectiveChild,
      );
    }

    return effectiveChild;
  }
}

/// A circle marker widget for [ShadMap].
///
/// Displays a simple circle marker at the specified position.
/// This returns a Widget that can be used as a child in a Marker.
class ShadMapCircleMarker extends StatelessWidget {
  const ShadMapCircleMarker({
    super.key,
    this.radius = 10,
    this.color,
    this.borderColor,
    this.borderWidth = 0,
  });

  /// Radius of the circle.
  final double radius;

  /// Fill color of the circle.
  final Color? color;

  /// Border color of the circle.
  final Color? borderColor;

  /// Border width.
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    final effectiveColor =
        color ??
        const Color(0xFF3b82f6); // Default blue

    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        color: effectiveColor,
        shape: BoxShape.circle,
        border:
            borderWidth > 0
                ? Border.all(
                  color: borderColor ?? const Color(0xFFFFFFFF),
                  width: borderWidth,
                )
                : null,
      ),
    );
  }
}

/// Extension on ShadMapController for marker management.
extension ShadMapMarkerExtension on ShadMapController {
  /// Programmatically move to a marker position.
  Future<void> moveToMarker(
    Geographic position, {
    double? zoom,
    double? bearing,
    double? tilt,
  }) async {
    await move(position, zoom: zoom, bearing: bearing, tilt: tilt);
  }
}
