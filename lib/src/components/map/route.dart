import 'package:flutter/widgets.dart';
import 'package:maplibre/maplibre.dart';
import 'package:shadcn_ui/src/components/map/map.dart';
import 'package:shadcn_ui/src/theme/theme.dart';

/// Creates a polyline layer for [ShadMap].
///
/// This function creates a [PolylineLayer] that can be used in the
/// `layers` parameter of [ShadMap].
///
/// Example:
/// ```dart
/// ShadMap(
///   layers: [
///     createShadMapRouteLayer(
///       points: [
///         Geographic(lon: -0.09, lat: 51.5),
///         Geographic(lon: -0.08, lat: 51.51),
///         Geographic(lon: -0.07, lat: 51.52),
///       ],
///       color: Colors.blue,
///       width: 4,
///     ),
///   ],
/// )
/// ```
PolylineLayer createShadMapRouteLayer({
  required List<Geographic> points,
  Color? color,
  double width = 4,
  List<int>? dashArray,
  BuildContext? context,
}) {
  Color effectiveColor;
  if (context != null) {
    final theme = ShadTheme.of(context);
    final routeTheme = theme.mapRouteTheme;
    // Parse hex color string if available
    final hexColor = routeTheme.lineColor;
    if (hexColor != null) {
      effectiveColor =
          color ??
          Color(
            int.parse(hexColor.replaceFirst('#', '0xFF')),
          );
    } else {
      effectiveColor = color ?? theme.colorScheme.primary;
    }
  } else {
    effectiveColor = color ?? const Color(0xFF3b82f6);
  }

  // Create PositionSeries from Geographic points
  // Geographic(lon, lat) maps to x, y in the position series
  final coords = <double>[];
  for (final point in points) {
    coords.add(point.lon);
    coords.add(point.lat);
  }

  // Create LineString and Feature
  final lineString = LineString(coords.positions());
  final feature = Feature<LineString>(geometry: lineString);

  return PolylineLayer(
    polylines: [feature],
    color: effectiveColor,
    width: width.toInt(),
    dashArray: dashArray,
  );
}

/// Extension on ShadMapController for route utilities.
extension ShadMapRouteExtension on ShadMapController {
  /// Fit the map to show all points in a route.
  Future<void> fitToRoute(
    List<Geographic> points, {
    EdgeInsets padding = const EdgeInsets.all(48),
  }) async {
    if (points.length < 2) return;

    // Calculate bounds
    var minLat = points.first.lat;
    var maxLat = points.first.lat;
    var minLon = points.first.lon;
    var maxLon = points.first.lon;

    for (final point in points.skip(1)) {
      if (point.lat < minLat) minLat = point.lat;
      if (point.lat > maxLat) maxLat = point.lat;
      if (point.lon < minLon) minLon = point.lon;
      if (point.lon > maxLon) maxLon = point.lon;
    }

    await fitBounds(
      southwest: Geographic(lon: minLon, lat: minLat),
      northeast: Geographic(lon: maxLon, lat: maxLat),
      padding: padding,
    );
  }
}
