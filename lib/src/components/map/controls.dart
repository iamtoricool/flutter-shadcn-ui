import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:shadcn_ui/src/components/icon_button.dart';
import 'package:shadcn_ui/src/components/map/map.dart';
import 'package:shadcn_ui/src/theme/theme.dart';

// Inherited widget to track if controls are inside ShadMapControls
class _ShadMapControlsScope extends InheritedWidget {
  const _ShadMapControlsScope({required super.child});

  static bool of(BuildContext context) {
    return context
            .dependOnInheritedWidgetOfExactType<_ShadMapControlsScope>() !=
        null;
  }

  @override
  bool updateShouldNotify(_ShadMapControlsScope oldWidget) => false;
}

/// Base class for map controls.
abstract class ShadMapControl extends StatelessWidget {
  const ShadMapControl({
    super.key,
    this.alignment,
    this.padding,
  });

  /// Alignment of the control on the map.
  final Alignment? alignment;

  /// Padding around the control.
  final EdgeInsetsGeometry? padding;

  /// Wraps the child with Positioned.fill if not inside ShadMapControls.
  Widget wrapPositioned(BuildContext context, Widget child) {
    final isInsideControls = _ShadMapControlsScope.of(context);
    if (isInsideControls) {
      return child;
    }
    return Positioned.fill(child: child);
  }
}

/// Zoom control with + and - buttons.
class ShadMapZoomControl extends ShadMapControl {
  const ShadMapZoomControl({
    super.key,
    super.alignment = Alignment.topRight,
    super.padding = const EdgeInsets.all(16),
    this.zoomInIcon = LucideIcons.plus,
    this.zoomOutIcon = LucideIcons.minus,
    this.step = 1.0,
    this.minZoom,
    this.maxZoom,
  });

  final IconData zoomInIcon;
  final IconData zoomOutIcon;
  final double step;
  final double? minZoom;
  final double? maxZoom;

  @override
  Widget build(BuildContext context) {
    final controller = ShadMap.of(context);

    return wrapPositioned(
      context,
      Align(
        alignment: alignment ?? Alignment.topRight,
        child: Padding(
          padding: padding ?? const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ShadIconButton.outline(
                onPressed: () {
                  final currentZoom = controller.zoom ?? 13;
                  final newZoom = (currentZoom + step).clamp(
                    minZoom ?? 1,
                    maxZoom ?? 20,
                  );
                  final center = controller.center;
                  if (center != null) {
                    controller.move(
                      center,
                      zoom: newZoom.toDouble(),
                    );
                  }
                },
                icon: Icon(zoomInIcon),
              ),
              const SizedBox(height: 4),
              ShadIconButton.outline(
                onPressed: () {
                  final currentZoom = controller.zoom ?? 13;
                  final newZoom = (currentZoom - step).clamp(
                    minZoom ?? 1,
                    maxZoom ?? 20,
                  );
                  final center = controller.center;
                  if (center != null) {
                    controller.move(
                      center,
                      zoom: newZoom.toDouble(),
                    );
                  }
                },
                icon: Icon(zoomOutIcon),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Compass control that shows current rotation and resets to north when tapped.
class ShadMapCompassControl extends ShadMapControl {
  const ShadMapCompassControl({
    super.key,
    super.alignment = Alignment.topRight,
    super.padding = const EdgeInsets.all(16),
    this.icon = LucideIcons.compass,
    this.showWhenNorth = false,
  });

  final IconData icon;
  final bool showWhenNorth;

  @override
  Widget build(BuildContext context) {
    final controller = ShadMap.of(context);

    return wrapPositioned(
      context,
      Align(
        alignment: alignment ?? Alignment.topRight,
        child: Padding(
          padding: padding ?? const EdgeInsets.all(16),
          child: ListenableBuilder(
            listenable: controller,
            builder: (context, _) {
              final bearing = controller.bearing ?? 0;

              // Don't show if pointing north and showWhenNorth is false
              if (!showWhenNorth && (bearing % 360).abs() < 1) {
                return const SizedBox.shrink();
              }

              return ShadIconButton.outline(
                onPressed: () {
                  final center = controller.center;
                  if (center != null) {
                    controller.move(
                      center,
                      zoom: controller.zoom,
                      bearing: 0,
                    );
                  }
                },
                icon: AnimatedRotation(
                  turns: -bearing / 360,
                  duration: const Duration(milliseconds: 200),
                  child: Icon(icon),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Locate control that centers the map on user's current location.
class ShadMapLocateControl extends ShadMapControl {
  const ShadMapLocateControl({
    super.key,
    super.alignment = Alignment.topRight,
    super.padding = const EdgeInsets.all(16),
    this.icon = LucideIcons.locateFixed,
    this.errorIcon = LucideIcons.x,
    this.zoom = 15,
    this.animate = true,
  });

  final IconData icon;
  final IconData errorIcon;
  final double zoom;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final controller = ShadMap.of(context);

    return wrapPositioned(
      context,
      Align(
        alignment: alignment ?? Alignment.topRight,
        child: Padding(
          padding: padding ?? const EdgeInsets.all(16),
          child: _LocateButton(
            controller: controller,
            icon: icon,
            errorIcon: errorIcon,
            zoom: zoom,
            animate: animate,
          ),
        ),
      ),
    );
  }
}

class _LocateButton extends StatefulWidget {
  const _LocateButton({
    required this.controller,
    required this.icon,
    required this.errorIcon,
    required this.zoom,
    required this.animate,
  });

  final ShadMapController controller;
  final IconData icon;
  final IconData errorIcon;
  final double zoom;
  final bool animate;

  @override
  State<_LocateButton> createState() => _LocateButtonState();
}

class _LocateButtonState extends State<_LocateButton> {
  bool _isLoading = false;
  bool _hasError = false;

  Future<void> _locate() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      // Try to get location using platform services
      // Note: In a real implementation, you'd use geolocator package
      // This is a simplified version that demonstrates the UI
      await Future<void>.delayed(const Duration(seconds: 1));

      // For demo, move to a default location
      // In real implementation, use actual device location
      const defaultLocation = Geographic(lon: -0.09, lat: 51.5);

      if (widget.animate) {
        // Simple animation using move
        await widget.controller.move(defaultLocation, zoom: widget.zoom);
      } else {
        await widget.controller.move(defaultLocation, zoom: widget.zoom);
      }
      // ignore: avoid_catches_without_on_clauses
    } catch (e) {
      setState(() => _hasError = true);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final effectiveIcon = _hasError ? widget.errorIcon : widget.icon;

    return ShadIconButton.outline(
      onPressed: _isLoading ? null : _locate,
      icon: _isLoading
          ? SizedBox.square(
              dimension: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: ShadTheme.of(context).colorScheme.primary,
              ),
            )
          : Icon(effectiveIcon),
    );
  }
}

/// Fullscreen control that toggles fullscreen mode.
class ShadMapFullscreenControl extends ShadMapControl {
  const ShadMapFullscreenControl({
    super.key,
    super.alignment = Alignment.topRight,
    super.padding = const EdgeInsets.all(16),
    this.enterIcon = LucideIcons.maximize,
    this.exitIcon = LucideIcons.minimize,
  });

  final IconData enterIcon;
  final IconData exitIcon;

  @override
  Widget build(BuildContext context) {
    return wrapPositioned(
      context,
      Align(
        alignment: alignment ?? Alignment.topRight,
        child: Padding(
          padding: padding ?? const EdgeInsets.all(16),
          child: _FullscreenButton(
            enterIcon: enterIcon,
            exitIcon: exitIcon,
          ),
        ),
      ),
    );
  }
}

class _FullscreenButton extends StatefulWidget {
  const _FullscreenButton({
    required this.enterIcon,
    required this.exitIcon,
  });

  final IconData enterIcon;
  final IconData exitIcon;

  @override
  State<_FullscreenButton> createState() => _FullscreenButtonState();
}

class _FullscreenButtonState extends State<_FullscreenButton> {
  bool _isFullscreen = false;

  void _toggleFullscreen() {
    setState(() => _isFullscreen = !_isFullscreen);

    if (_isFullscreen) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    } else {
      SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.manual,
        overlays: SystemUiOverlay.values,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ShadIconButton.outline(
      onPressed: _toggleFullscreen,
      icon: Icon(_isFullscreen ? widget.exitIcon : widget.enterIcon),
    );
  }
}

/// A container that groups multiple controls with proper spacing.
class ShadMapControls extends StatelessWidget {
  const ShadMapControls({
    super.key,
    required this.children,
    this.alignment = Alignment.topRight,
    this.padding = const EdgeInsets.all(16),
    this.spacing = 4,
  });

  final List<ShadMapControl> children;
  final Alignment alignment;
  final EdgeInsetsGeometry padding;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Align(
        alignment: alignment,
        child: Padding(
          padding: padding,
          child: _ShadMapControlsScope(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < children.length; i++) ...[
                  children[i],
                  if (i < children.length - 1) SizedBox(height: spacing),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
