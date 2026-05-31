import 'package:flutter/widgets.dart';
import 'package:maplibre/maplibre.dart';
import 'package:shadcn_ui/src/theme/theme.dart';
import 'package:shadcn_ui/src/utils/border.dart';

export 'package:maplibre/maplibre.dart'
    show
        AndroidPlatformViewMode,
        BearingRenderMode,
        BearingTrackMode,
        CameraChangeReason,
        Geographic,
        LngLatBounds,
        MapCamera,
        MapController,
        MapEvent,
        MapEventCameraIdle,
        MapEventClick,
        MapEventDoubleClick,
        MapEventIdle,
        MapEventLongClick,
        MapEventMapCreated,
        MapEventMoveCamera,
        MapEventSecondaryClick,
        MapEventStartMoveCamera,
        MapEventStyleLoaded,
        MapGestures,
        Marker,
        WidgetLayer;

/// Controller for [ShadMap].
///
/// Wraps the [MapController] from maplibre package for programmatic control.
class ShadMapController extends ChangeNotifier {
  ShadMapController();

  MapController? _internalController;

  MapController? get internal => _internalController;

  /// Current center position.
  Geographic? get center => _internalController?.camera?.center;

  /// Current zoom level.
  double? get zoom => _internalController?.camera?.zoom;

  /// Current bearing/rotation in degrees.
  double? get bearing => _internalController?.camera?.bearing;

  /// Current tilt/pitch in degrees.
  double? get tilt => _internalController?.camera?.pitch;

  /// Whether the map is ready.
  bool get ready => _internalController != null;

  /// Called when the internal controller is created.
  void attach(MapController controller) {
    _internalController = controller;
    notifyListeners();
  }

  /// Move the map to a new center with optional zoom and bearing.
  Future<void> move(
    Geographic center, {
    double? zoom,
    double? bearing,
    double? tilt,
  }) async {
    if (_internalController == null) return;

    await _internalController!.animateCamera(
      center: center,
      zoom: zoom ?? this.zoom ?? 13,
      bearing: bearing ?? this.bearing ?? 0,
      pitch: tilt ?? this.tilt ?? 0,
    );
    notifyListeners();
  }

  /// Animate the camera to a new position.
  Future<void> animateCamera({
    Geographic? center,
    double? zoom,
    double? bearing,
    double? tilt,
  }) async {
    if (_internalController == null) return;

    await _internalController!.animateCamera(
      center: center,
      zoom: zoom ?? this.zoom ?? 13,
      bearing: bearing ?? this.bearing ?? 0,
      pitch: tilt ?? this.tilt ?? 0,
    );
    notifyListeners();
  }

  /// Fit the map to bounds.
  Future<void> fitBounds({
    required Geographic southwest,
    required Geographic northeast,
    EdgeInsets padding = const EdgeInsets.all(24),
  }) async {
    if (_internalController == null) return;

    await _internalController!.fitBounds(
      bounds: LngLatBounds(
        longitudeWest: southwest.lon,
        longitudeEast: northeast.lon,
        latitudeSouth: southwest.lat,
        latitudeNorth: northeast.lat,
      ),
      padding: padding,
    );
    notifyListeners();
  }

  @override
  void dispose() {
    _internalController = null;
    super.dispose();
  }
}

/// Viewport state for the map.
class ShadMapViewport {
  const ShadMapViewport({
    required this.center,
    required this.zoom,
    this.bearing = 0,
    this.tilt = 0,
  });

  final Geographic center;
  final double zoom;
  final double bearing;
  final double tilt;
}

/// A map widget powered by maplibre with shadcn/ui theming.
///
/// Supports light/dark theme detection, custom styles, and
/// full viewport control using a declarative widget-based API.
class ShadMap extends StatefulWidget {
  const ShadMap({
    super.key,
    this.controller,
    this.initialCenter,
    this.initialZoom,
    this.minZoom,
    this.maxZoom,
    this.viewport,
    this.onViewportChange,
    this.onTap,
    this.onLongPress,
    this.onMapReady,
    this.onStyleLoaded,
    this.backgroundColor,
    this.style,
    this.lightStyleUrl,
    this.darkStyleUrl,
    this.gestures = const MapGestures.all(),
    this.androidMode = AndroidPlatformViewMode.hc,
    this.loadingWidget,
    this.radius,
    this.border,
    this.shadows,
    this.padding,
    this.controls,
    this.layers = const [],
    this.children = const [],
    this.height,
    this.width,
  });

  /// Gets the [ShadMapController] from the nearest [ShadMap] ancestor.
  static ShadMapController of(BuildContext context) {
    final state = context.findAncestorStateOfType<_ShadMapState>();
    if (state == null) {
      throw FlutterError(
        'ShadMap.of() called with a context that does not contain a ShadMap.',
      );
    }
    return state._controller;
  }

  /// Gets the [ShadMapController] from the nearest [ShadMap] ancestor, or null
  /// if none exists.
  static ShadMapController? maybeOf(BuildContext context) {
    final state = context.findAncestorStateOfType<_ShadMapState>();
    return state?._controller;
  }

  /// Controller for programmatic map control.
  final ShadMapController? controller;

  /// Initial center position.
  final Geographic? initialCenter;

  /// Initial zoom level.
  final double? initialZoom;

  /// Minimum zoom level.
  final double? minZoom;

  /// Maximum zoom level.
  final double? maxZoom;

  /// Controlled viewport. When provided, the map becomes controlled.
  final ShadMapViewport? viewport;

  /// Callback when viewport changes.
  final ValueChanged<ShadMapViewport>? onViewportChange;

  /// Callback when the map is tapped.
  final void Function(Geographic position)? onTap;

  /// Callback when the map is long-pressed.
  final void Function(Geographic position)? onLongPress;

  /// Callback when the map is ready.
  final VoidCallback? onMapReady;

  /// Callback when the map style is loaded.
  final StyleLoadedCallback? onStyleLoaded;

  /// Background color of the map.
  final Color? backgroundColor;

  /// Full style JSON URL or asset path.
  /// When provided, overrides lightStyleUrl/darkStyleUrl.
  final String? style;

  /// Style URL for light mode.
  /// Defaults to CartoDB Positron style.
  final String? lightStyleUrl;

  /// Style URL for dark mode.
  /// Defaults to CartoDB Dark Matter style.
  final String? darkStyleUrl;

  /// Gesture configuration.
  final MapGestures gestures;

  /// Android platform view mode.
  /// Defaults to [AndroidPlatformViewMode.hc] for better gesture handling.
  final AndroidPlatformViewMode androidMode;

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

  /// Controls to display on the map.
  final List<Widget>? controls;

  /// Map layers (polyline layers, etc) displayed under markers.
  final List<Layer> layers;

  /// Map widget children (WidgetLayer for markers, etc).
  final List<Widget> children;

  /// Height of the map container.
  final double? height;

  /// Width of the map container.
  final double? width;

  /// Default light mode style URL (CartoDB Positron).
  static const String defaultLightStyleUrl =
      'https://basemaps.cartocdn.com/gl/positron-gl-style/style.json';

  /// Default dark mode style URL (CartoDB Dark Matter).
  static const String defaultDarkStyleUrl =
      'https://basemaps.cartocdn.com/gl/dark-matter-gl-style/style.json';

  @override
  State<ShadMap> createState() => _ShadMapState();
}

class _ShadMapState extends State<ShadMap> {
  late final ShadMapController _controller;
  String? _appliedStyleUrl;
  bool _isStyleLoading = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? ShadMapController();
  }

  @override
  void didUpdateWidget(covariant ShadMap oldWidget) {
    super.didUpdateWidget(oldWidget);

    final theme = ShadTheme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final effectiveStyleUrl =
        widget.style ??
        (isDark ? widget.darkStyleUrl : widget.lightStyleUrl) ??
        (isDark ? theme.mapTheme.darkStyleUrl : theme.mapTheme.lightStyleUrl) ??
        (isDark ? ShadMap.defaultDarkStyleUrl : ShadMap.defaultLightStyleUrl);

    // Handle style changes when theme switches
    if (_appliedStyleUrl != null &&
        _appliedStyleUrl != effectiveStyleUrl &&
        _controller.ready &&
        !_isStyleLoading) {
      _isStyleLoading = true;
      _controller.internal!.setStyle(effectiveStyleUrl);
    }

    // Handle controlled viewport updates
    if (widget.viewport != null && _controller.ready) {
      final currentCenter = _controller.center;
      final currentZoom = _controller.zoom;
      final newCenter = widget.viewport!.center;
      final newZoom = widget.viewport!.zoom;

      if (currentCenter != newCenter || currentZoom != newZoom) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _controller.move(
            newCenter,
            zoom: newZoom,
            bearing: widget.viewport!.bearing,
            tilt: widget.viewport!.tilt,
          );
        });
      }
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _onMapCreated(MapController controller) {
    _controller.attach(controller);

    // Set initial applied style URL
    final theme = ShadTheme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    _appliedStyleUrl =
        widget.style ??
        (isDark ? widget.darkStyleUrl : widget.lightStyleUrl) ??
        (isDark ? theme.mapTheme.darkStyleUrl : theme.mapTheme.lightStyleUrl) ??
        (isDark ? ShadMap.defaultDarkStyleUrl : ShadMap.defaultLightStyleUrl);

    widget.onMapReady?.call();
  }

  void _onStyleLoaded(StyleController style) {
    // Style has loaded, update the applied URL and clear loading state
    if (_isStyleLoading) {
      final theme = ShadTheme.of(context);
      final isDark = theme.brightness == Brightness.dark;
      _appliedStyleUrl =
          widget.style ??
          (isDark ? widget.darkStyleUrl : widget.lightStyleUrl) ??
          (isDark
              ? theme.mapTheme.darkStyleUrl
              : theme.mapTheme.lightStyleUrl) ??
          (isDark ? ShadMap.defaultDarkStyleUrl : ShadMap.defaultLightStyleUrl);

      setState(() {
        _isStyleLoading = false;
      });
    }

    widget.onStyleLoaded?.call(style);
  }

  void _onEvent(MapEvent event) {
    if (event is MapEventClick) {
      widget.onTap?.call(event.point);
    } else if (event is MapEventLongClick) {
      widget.onLongPress?.call(event.point);
    } else if (event is MapEventMoveCamera) {
      widget.onViewportChange?.call(
        ShadMapViewport(
          center: event.camera.center,
          zoom: event.camera.zoom,
          bearing: event.camera.bearing,
          tilt: event.camera.pitch,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final mapTheme = theme.mapTheme;

    final effectiveBackgroundColor =
        widget.backgroundColor ??
        mapTheme.backgroundColor ??
        theme.colorScheme.background;

    final isDark = theme.brightness == Brightness.dark;
    final effectiveStyleUrl =
        widget.style ??
        (isDark ? widget.darkStyleUrl : widget.lightStyleUrl) ??
        (isDark ? mapTheme.darkStyleUrl : mapTheme.lightStyleUrl) ??
        (isDark ? ShadMap.defaultDarkStyleUrl : ShadMap.defaultLightStyleUrl);

    final effectiveRadius = widget.radius ?? mapTheme.radius ?? theme.radius;

    final effectiveBorder =
        widget.border ??
        mapTheme.border ??
        ShadBorder.all(
          color: theme.colorScheme.border,
          width: 1,
        );

    final effectiveShadows = widget.shadows ?? mapTheme.shadows;
    final effectivePadding = widget.padding ?? mapTheme.padding;

    // Don't provide layers while style is loading to avoid JNI errors
    final layers = _isStyleLoading ? const <Layer>[] : widget.layers;

    Widget map = MapLibreMap(
      options: MapOptions(
        initStyle: effectiveStyleUrl,
        initCenter:
            widget.initialCenter ?? const Geographic(lon: -0.09, lat: 51.5),
        initZoom: widget.initialZoom ?? 13,
        initBearing: widget.viewport?.bearing ?? 0,
        initPitch: widget.viewport?.tilt ?? 0,
        minZoom: widget.minZoom ?? 0,
        maxZoom: widget.maxZoom ?? 22,
        gestures: widget.gestures,
        androidMode: widget.androidMode,
      ),
      onMapCreated: _onMapCreated,
      onStyleLoaded: _onStyleLoaded,
      onEvent: _onEvent,
      layers: layers,
      children: [
        ...widget.children,
        if (widget.controls != null && widget.controls!.isNotEmpty)
          Stack(children: widget.controls!),
      ],
    );

    // Add loading overlay if provided
    if (widget.loadingWidget != null) {
      map = Stack(
        children: [
          map,
          Positioned.fill(
            child: IgnorePointer(
              child: Center(child: widget.loadingWidget),
            ),
          ),
        ],
      );
    }

    return Container(
      width: widget.width,
      height: widget.height,
      padding: effectivePadding,
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        borderRadius: effectiveRadius,
        border: effectiveBorder.toBorder(),
        boxShadow: effectiveShadows,
      ),
      clipBehavior: Clip.antiAlias,
      child: map,
    );
  }
}
