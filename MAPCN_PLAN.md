# Mapcn Implementation Plan for Flutter shadcn-ui

## Overview
Implement a map component library for Flutter shadcn-ui, inspired by the React mapcn project. This will provide map components that follow shadcn/ui patterns with full customization via themes.

---

## Architecture Analysis

### Current shadcn-ui Flutter Structure:
1. **Component Structure**:
   - Main component: `lib/src/components/{component}.dart`
   - Grouped components: `lib/src/components/{group}/` (e.g., `form/`)
   - Theme: `lib/src/theme/components/{component}.dart` (uses `@themeGen` code generation)
   - Theme registration: `lib/src/theme/data.dart`, `lib/src/theme/themes/base.dart`
   - Export: `lib/shadcn_ui.dart`

2. **Theme Pattern**:
   - Components use `ShadTheme.of(context)` to get theme data
   - Theme properties fallback: prop → theme.componentTheme → default
   - Uses `theme_extensions_builder` for code generation of theme extensions
   - Themes have `canMerge` and `lerp` for animation support

3. **Code Generation**:
   - Run `build_runner` to generate `.g.theme.dart` files
   - Uses `@themeGen` annotation from `theme_extensions_builder_annotation`

---

## File Structure

```
lib/
├── src/
│   ├── components/
│   │   └── map/                      # Map components directory
│   │       ├── map.dart              # Core ShadMap
│   │       ├── controller.dart       # ShadMapController
│   │       ├── marker.dart           # ShadMapMarker
│   │       ├── popup.dart            # ShadMapPopup
│   │       ├── tooltip.dart          # ShadMapTooltip
│   │       ├── route.dart            # ShadMapRoute
│   │       └── controls.dart         # Control widgets
│   ├── theme/
│   │   └── components/
│   │       └── map/                  # Map themes directory
│   │           ├── map.dart          # ShadMapTheme
│   │           ├── marker.dart       # ShadMapMarkerTheme
│   │           ├── popup.dart        # ShadMapPopupTheme
│   │           ├── route.dart        # ShadMapRouteTheme
│   │           └── controls.dart     # ShadMapControlsTheme
│   └── utils/
│       └── map.dart                  # Map utilities, extensions
├── shadcn_ui.dart                    # Export all map components
```

---

## Implementation Components

### Phase 1: Core Map Infrastructure

#### 1.1 Dependencies
Add to `pubspec.yaml`:
```yaml
dependencies:
  flutter_map: ^8.0.0      # Main map library (Flutter equivalent of MapLibre)
  latlong2: ^0.9.0         # LatLng coordinates
```

**Rationale**: `flutter_map` is the most mature and widely used mapping library for Flutter, similar to how MapLibre is used in the React ecosystem.

#### 1.2 Core Map Component (`lib/src/components/map/map.dart`)
**ShadMap** - The main map widget with:
- Theme-aware basemap (light/dark)
- Viewport control (center, zoom, bearing, pitch)
- Controller pattern for programmatic control
- Loading states
- Custom style support

**Key Features**:
- Light/dark theme auto-detection
- Default tile providers (OpenStreetMap, CartoDB)
- Controlled and uncontrolled modes
- Gesture handling configuration

#### 1.3 Map Theme (`lib/src/theme/components/map/map.dart`)
**ShadMapTheme** with:
- `backgroundColor`
- `lightTileUrl`
- `darkTileUrl`
- `minZoom`, `maxZoom`
- `interactionOptions`
- `loadingWidget`

#### 1.4 Map Controller (`lib/src/components/map/controller.dart`)
**ShadMapController**:
- `moveTo(LatLng, zoom)`
- `fitBounds(LatLngBounds)`
- `getCurrentViewport()`
- Stream of viewport changes

---

### Phase 2: Map Child Components

#### 2.1 Markers (`lib/src/components/map/marker.dart`)
**ShadMapMarker** - Customizable map markers:
- Child widget support (any Flutter widget as marker)
- Size configuration
- Anchor point configuration
- Tap handling

**ShadMapMarkerLayer** - Layer to hold multiple markers

#### 2.2 Popups (`lib/src/components/map/popup.dart`)
**ShadMapPopup** - Popup shown on marker tap:
- Uses existing portal/overlay system
- Anchored to marker position
- Theme-aware styling (uses ShadPopover styles)
- Close on tap outside option
- Animation support

#### 2.3 Tooltips (`lib/src/components/map/tooltip.dart`)
**ShadMapTooltip** - Hover/press tooltip for markers:
- ShadTooltip integration
- Follows marker position

#### 2.4 Routes (`lib/src/components/map/route.dart`)
**ShadMapRoute** - Draw routes on map:
- Polyline layer
- Customizable stroke color, width
- Dashed line support
- Animation support for route drawing

---

### Phase 3: Map Controls

#### 3.1 Control Components (`lib/src/components/map/controls.dart`)
All controls are standalone widgets that can be composed:

**ShadMapZoomControl** - +/- buttons
**ShadMapCompassControl** - Rotation indicator with reset
**ShadMapLocateControl** - Center on user location
**ShadMapFullscreenControl** - Toggle fullscreen

Each control:
- Uses ShadButton styles
- Theme-aware
- Optional positioning (top-left, top-right, etc.)

---

### Phase 4: Pre-built Blocks

#### 4.1 Example Blocks (in playground)
Following mapcn's block pattern:

1. **Analytics Map** - Map with data overlays, charts
2. **Delivery Tracker** - Route with progress indicator
3. **Heatmap** - Density visualization
4. **Logistics Network** - Animated arc lines between points

---

## Theme Integration

### Updates to Existing Files:

1. **lib/src/theme/data.dart**:
   - Add `ShadMapTheme? mapTheme` parameter
   - Add to constructor and merge logic

2. **lib/src/theme/themes/base.dart**:
   - Add `ShadMapTheme mapTheme()` abstract method
   - Add to ShadBaseTheme constructor

3. **lib/src/theme/themes/default_theme_variant.dart**:
   - Implement `mapTheme()` with sensible defaults

4. **lib/shadcn_ui.dart**:
   - Export all map components and themes
   ```dart
   // Map components
   export 'src/components/map/map.dart';
   export 'src/components/map/controller.dart';
   export 'src/components/map/marker.dart';
   export 'src/components/map/popup.dart';
   export 'src/components/map/tooltip.dart';
   export 'src/components/map/route.dart';
   export 'src/components/map/controls.dart';

   // Map themes
   export 'src/theme/components/map/map.dart';
   export 'src/theme/components/map/marker.dart';
   export 'src/theme/components/map/popup.dart';
   export 'src/theme/components/map/route.dart';
   export 'src/theme/components/map/controls.dart';
   ```

---

## API Design

### Basic Usage
```dart
ShadMap(
  initialCenter: LatLng(51.5, -0.09),
  initialZoom: 13,
  children: [
    ShadMapMarkerLayer(
      markers: [
        ShadMapMarker(
          point: LatLng(51.5, -0.09),
          child: Icon(LucideIcons.mapPin),
          popupBuilder: (context) => ShadMapPopup(
            child: Text('London'),
          ),
        ),
      ],
    ),
  ],
)
```

### With Controls
```dart
ShadMap(
  controls: const [
    ShadMapZoomControl(alignment: Alignment.topRight),
    ShadMapCompassControl(alignment: Alignment.topRight),
    ShadMapLocateControl(alignment: Alignment.topRight),
  ],
  children: [...],
)
```

### Themed
```dart
ShadTheme(
  data: ShadThemeData(
    mapTheme: ShadMapTheme(
      lightTileUrl: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
      darkTileUrl: 'https://carto.com/dark/{z}/{x}/{y}.png',
    ),
  ),
  child: ShadMap(...),
)
```

---

## Implementation Steps

1. **Add Dependencies** - Update pubspec.yaml with flutter_map, latlong2

2. **Create Directory Structure**:
   ```
   lib/src/components/map/
   lib/src/theme/components/map/
   ```

3. **Create Core Map Component**:
   - ShadMap widget with flutter_map integration
   - Theme integration
   - Controller support

4. **Create Theme Files**:
   - ShadMapTheme with code generation
   - Wire into theme system (data.dart, base.dart, default_theme_variant.dart)

5. **Create Child Components**:
   - Markers with popup support
   - Routes
   - Controls

6. **Add Exports** to `shadcn_ui.dart`

7. **Run Code Generation**:
   ```bash
   dart run build_runner build
   ```

8. **Add Example Pages** (playground):
   - Basic map
   - Markers & popups
   - Routes
   - Controls
   - Full analytics block

---

## Design Decisions

### Why flutter_map over maplibre_gl?
- `flutter_map` is pure Dart, no platform views required
- Better performance on all platforms
- More Flutter-native architecture
- Active maintenance and larger community

### Theme Auto-Detection
- Listen to `ShadTheme.of(context).brightness`
- Switch tile URLs automatically
- Override via explicit `theme` prop

### Controller Pattern
- Similar to TextEditingController
- Allows programmatic control from outside
- Stream-based for reactive updates

### Composability
- Controls are separate widgets, not built-in
- Allows flexible positioning
- Users can create custom controls easily

### Directory Structure
Following the form pattern:
- Components grouped in `map/` subdirectory
- Themes grouped in `map/` subdirectory
- Clean separation of concerns
- Easy to find all map-related code

---

## Testing Strategy

1. **Unit Tests**: Controller logic, theme merging
2. **Widget Tests**: Component rendering, interaction
3. **Integration Tests**: Full map scenarios in playground

---

## Documentation

1. **Component Documentation**: Inline dartdocs
2. **Playground Examples**: One page per feature
3. **README Update**: Installation, basic usage
