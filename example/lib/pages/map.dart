import 'package:example/common/base_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

// Simulated active users data
final activeUsers = [
  (lat: 40.7128, lng: -74.0060, intensity: 0.9), // New York
  (lat: 51.5074, lng: -0.1278, intensity: 0.8), // London
  (lat: 35.6762, lng: 139.6503, intensity: 0.85), // Tokyo
  (lat: 37.7749, lng: -122.4194, intensity: 0.75), // San Francisco
  (lat: 48.8566, lng: 2.3522, intensity: 0.7), // Paris
  (lat: 52.5200, lng: 13.4050, intensity: 0.65), // Berlin
  (lat: 55.7558, lng: 37.6173, intensity: 0.6), // Moscow
  (lat: -33.8688, lng: 151.2093, intensity: 0.55), // Sydney
  (lat: 19.4326, lng: -99.1332, intensity: 0.5), // Mexico City
  (lat: 39.9042, lng: 116.4074, intensity: 0.8), // Beijing
  (lat: 28.6139, lng: 77.2090, intensity: 0.7), // New Delhi
  (lat: -23.5505, lng: -46.6333, intensity: 0.6), // São Paulo
];

// EV charging stations in SF
final evStations = [
  (lat: 37.7749, lng: -122.4194, type: 'fast', available: true),
  (lat: 37.7849, lng: -122.4094, type: 'standard', available: true),
  (lat: 37.7649, lng: -122.4294, type: 'fast', available: false),
  (lat: 37.7949, lng: -122.4394, type: 'standard', available: true),
  (lat: 37.7549, lng: -122.3994, type: 'fast', available: true),
];

// NYC trending spots
final trendingSpots = [
  (lat: 40.7484, lng: -73.9857, name: 'Empire State', trend: 0.95),
  (lat: 40.7580, lng: -73.9855, name: 'Times Square', trend: 0.88),
  (lat: 40.7614, lng: -73.9776, name: 'Central Park', trend: 0.82),
  (lat: 40.7056, lng: -74.0134, name: 'Wall Street', trend: 0.75),
];

// Central Park loop route
final centralParkRoute = [
  Geographic(lon: -73.9819, lat: 40.7681),
  Geographic(lon: -73.9719, lat: 40.7681),
  Geographic(lon: -73.9719, lat: 40.7641),
  Geographic(lon: -73.9819, lat: 40.7641),
  Geographic(lon: -73.9819, lat: 40.7681),
];

// London delivery route
final deliveryRoute = [
  Geographic(lon: -0.1278, lat: 51.5074), // Start
  Geographic(lon: -0.0922, lat: 51.5155),
  Geographic(lon: -0.1569, lat: 51.5234),
  Geographic(lon: -0.1419, lat: 51.5014), // End
];

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final activeUsersController = ShadMapController();
  final routeController = ShadMapController();
  final globeController = ShadMapController();
  final evController = ShadMapController();
  final trendingController = ShadMapController();
  final deliveryController = ShadMapController();

  @override
  void dispose() {
    activeUsersController.dispose();
    routeController.dispose();
    globeController.dispose();
    evController.dispose();
    trendingController.dispose();
    deliveryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return BaseScaffold(
      appBarTitle: 'Map',
      wrapSingleChildInColumn: false,
      wrapChildrenInScrollable: true,
      children: [
        // Title Section
        Padding(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Beautiful Maps',
                style: theme.textTheme.h2,
              ),
              const SizedBox(height: 8),
              Text(
                'A collection of map components for Flutter, built on top of maplibre with shadcn/ui theming.',
                style: theme.textTheme.muted,
              ),
            ],
          ),
        ),

        // Maps Grid
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth > 900;
            return Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                // Active Users Map (Large)
                SizedBox(
                  width: isWide
                      ? constraints.maxWidth * 0.6
                      : constraints.maxWidth,
                  height: 400,
                  child: _ActiveUsersMap(
                    controller: activeUsersController,
                  ),
                ),

                // Route Map (Medium)
                SizedBox(
                  width: isWide
                      ? constraints.maxWidth * 0.35
                      : constraints.maxWidth,
                  height: 400,
                  child: _RouteMap(controller: routeController),
                ),

                // Globe View (Small)
                SizedBox(
                  width: isWide
                      ? constraints.maxWidth * 0.28
                      : constraints.maxWidth,
                  height: 300,
                  child: _GlobeMap(controller: globeController),
                ),

                // EV Charging Map (Medium)
                SizedBox(
                  width: isWide
                      ? constraints.maxWidth * 0.34
                      : constraints.maxWidth,
                  height: 300,
                  child: _EVChargingMap(controller: evController),
                ),

                // Trending Map (Medium)
                SizedBox(
                  width: isWide
                      ? constraints.maxWidth * 0.34
                      : constraints.maxWidth,
                  height: 300,
                  child: _TrendingMap(controller: trendingController),
                ),

                // Delivery Map (Full width)
                SizedBox(
                  width: constraints.maxWidth,
                  height: 350,
                  child: _DeliveryMap(controller: deliveryController),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

// Active Users Map Card
class _ActiveUsersMap extends StatelessWidget {
  final ShadMapController controller;

  const _ActiveUsersMap({required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    // Create markers for active users
    final markers = <Marker>[
      for (final user in activeUsers)
        Marker(
          point: Geographic(lon: user.lng, lat: user.lat),
          size: Size(12 + user.intensity * 16, 12 + user.intensity * 16),
          alignment: Alignment.center,
          child: ShadMapCircleMarker(
            radius: 6 + user.intensity * 8,
            color: user.intensity > 0.8
                ? Colors.green
                : user.intensity > 0.6
                    ? Colors.orange
                    : Colors.blue,
            borderColor: Colors.white,
            borderWidth: 2,
          ),
        ),
    ];

    return ShadCard(
      padding: EdgeInsets.zero,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: theme.radius,
            child: ShadMap(
              controller: controller,
              initialCenter: const Geographic(lon: 0, lat: 30),
              initialZoom: 2,
              minZoom: 1,
              maxZoom: 10,
              gestures: const MapGestures.all(),
              children: [
                WidgetLayer(markers: markers),
              ],
            ),
          ),

          // Stats overlay
          Positioned(
            top: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.popover.withValues(alpha: 0.95),
                borderRadius: theme.radius,
                border: Border.all(color: theme.colorScheme.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'ACTIVE USERS',
                    style: theme.textTheme.small.copyWith(
                      color: theme.colorScheme.mutedForeground,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '2,847',
                    style: theme.textTheme.h2.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        LucideIcons.trendingUp,
                        size: 14,
                        color: Colors.green,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '+12.5% vs last hour',
                        style: theme.textTheme.small.copyWith(
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Legend
          Positioned(
            bottom: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: theme.colorScheme.popover.withValues(alpha: 0.95),
                borderRadius: theme.radius,
                border: Border.all(color: theme.colorScheme.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _LegendItem(
                    color: Colors.green,
                    label: 'High',
                    theme: theme,
                  ),
                  const SizedBox(width: 12),
                  _LegendItem(
                    color: Colors.orange,
                    label: 'Medium',
                    theme: theme,
                  ),
                  const SizedBox(width: 12),
                  _LegendItem(
                    color: Colors.blue,
                    label: 'Low',
                    theme: theme,
                  ),
                ],
              ),
            ),
          ),

          // Info button
          Positioned(
            bottom: 16,
            right: 16,
            child: ShadIconButton.outline(
              onPressed: () {},
              icon: const Icon(LucideIcons.info, size: 16),
              width: 32,
              height: 32,
            ),
          ),
        ],
      ),
    );
  }
}

// Route Map Card
class _RouteMap extends StatefulWidget {
  final ShadMapController controller;

  const _RouteMap({required this.controller});

  @override
  State<_RouteMap> createState() => _RouteMapState();
}

class _RouteMapState extends State<_RouteMap> {
  void _recenter() {
    widget.controller.move(
      const Geographic(lon: -73.977, lat: 40.766),
      zoom: 14.5,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    // Create markers for start/end points
    final markers = <Marker>[
      Marker(
        point: centralParkRoute.first,
        size: const Size(24, 24),
        alignment: Alignment.center,
        child: const ShadMapCircleMarker(
          radius: 12,
          color: Colors.green,
          borderColor: Colors.white,
          borderWidth: 2,
        ),
      ),
      Marker(
        point: centralParkRoute.last,
        size: const Size(24, 24),
        alignment: Alignment.center,
        child: const ShadMapCircleMarker(
          radius: 12,
          color: Colors.red,
          borderColor: Colors.white,
          borderWidth: 2,
        ),
      ),
    ];

    return ShadCard(
      padding: EdgeInsets.zero,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: theme.radius,
            child: ShadMap(
              controller: widget.controller,
              initialCenter: const Geographic(lon: -73.977, lat: 40.766),
              initialZoom: 14.5,
              layers: [
                // Route polyline
                createShadMapRouteLayer(
                  points: centralParkRoute,
                  color: Colors.green,
                  width: 4,
                ),
              ],
              children: [
                WidgetLayer(markers: markers),
              ],
            ),
          ),

          // Route info overlay
          Positioned(
            top: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.popover.withValues(alpha: 0.95),
                borderRadius: theme.radius,
                border: Border.all(color: theme.colorScheme.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    LucideIcons.route,
                    size: 16,
                    color: Colors.green,
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Central Park Loop',
                        style: theme.textTheme.small.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Row(
                        children: [
                          _StatBadge(
                            icon: LucideIcons.ruler,
                            value: '6.2',
                            unit: 'miles',
                            theme: theme,
                          ),
                          const SizedBox(width: 8),
                          _StatBadge(
                            icon: LucideIcons.clock,
                            value: '32',
                            unit: 'mins',
                            theme: theme,
                          ),
                          const SizedBox(width: 8),
                          _StatBadge(
                            icon: LucideIcons.flame,
                            value: '285',
                            unit: 'cal',
                            theme: theme,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Recenter button
          Positioned(
            bottom: 16,
            right: 16,
            child: ShadIconButton.outline(
              onPressed: _recenter,
              icon: const Icon(LucideIcons.crosshair, size: 16),
              width: 32,
              height: 32,
            ),
          ),
        ],
      ),
    );
  }
}

// Globe Map Card
class _GlobeMap extends StatefulWidget {
  final ShadMapController controller;

  const _GlobeMap({required this.controller});

  @override
  State<_GlobeMap> createState() => _GlobeMapState();
}

class _GlobeMapState extends State<_GlobeMap> {
  final locations = [
    (name: 'New York', lat: 40.7128, lng: -74.0060),
    (name: 'London', lat: 51.5074, lng: -0.1278),
    (name: 'Tokyo', lat: 35.6762, lng: 139.6503),
    (name: 'Sydney', lat: -33.8688, lng: 151.2093),
    (name: 'São Paulo', lat: -23.5505, lng: -46.6333),
  ];
  int currentLocation = 0;

  void _flyToNext() {
    setState(() {
      currentLocation = (currentLocation + 1) % locations.length;
    });
    final loc = locations[currentLocation];
    widget.controller.move(
      Geographic(lon: loc.lng, lat: loc.lat),
      zoom: 10,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    // Create markers for locations
    final markers = <Marker>[
      for (final loc in locations)
        Marker(
          point: Geographic(lon: loc.lng, lat: loc.lat),
          size: const Size(16, 16),
          alignment: Alignment.center,
          child: const ShadMapCircleMarker(
            radius: 8,
            color: Colors.cyan,
            borderColor: Colors.white,
            borderWidth: 2,
          ),
        ),
    ];

    return ShadCard(
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: theme.radius,
        child: Container(
          color: const Color(0xFF1a1a2e), // Dark globe background
          child: Stack(
            children: [
              // Circular clipped map to look like globe
              Center(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: ClipOval(
                    child: ShadMap(
                      controller: widget.controller,
                      initialCenter: const Geographic(lon: 0, lat: 20),
                      initialZoom: 1.8,
                      minZoom: 1,
                      maxZoom: 10,
                      gestures: const MapGestures.all(),
                      darkStyleUrl:
                          'https://basemaps.cartocdn.com/gl/dark-matter-gl-style/style.json',
                      children: [
                        WidgetLayer(markers: markers),
                      ],
                    ),
                  ),
                ),
              ),

              // Globe shadow/edge effect
              Center(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.1),
                        width: 1,
                      ),
                      gradient: RadialGradient(
                        center: Alignment.center,
                        radius: 0.85,
                        colors: [
                          Colors.transparent,
                          Colors.transparent,
                          const Color(0xFF1a1a2e).withValues(alpha: 0.3),
                          const Color(0xFF1a1a2e),
                        ],
                        stops: const [0.0, 0.7, 0.9, 1.0],
                      ),
                    ),
                  ),
                ),
              ),

              // Labels on the globe
              const Positioned(
                top: 60,
                left: 40,
                child: Text(
                  'NORTH\nAMERICA',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                    height: 1.2,
                  ),
                ),
              ),

              const Positioned(
                top: 60,
                right: 30,
                child: Text(
                  'EUROPE',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),

              const Positioned(
                bottom: 80,
                right: 40,
                child: Text(
                  'SOUTH\nAMERICA',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                    height: 1.2,
                  ),
                ),
              ),

              // "Fly to" button
              Positioned(
                top: 16,
                left: 16,
                child: GestureDetector(
                  onTap: _flyToNext,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.popover.withValues(alpha: 0.9),
                      borderRadius: theme.radius,
                      border: Border.all(color: theme.colorScheme.border),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          LucideIcons.plane,
                          size: 14,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'FLY TO',
                          style: theme.textTheme.small.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Fly button
              Positioned(
                top: 16,
                right: 16,
                child: ShadIconButton.outline(
                  onPressed: _flyToNext,
                  icon: const Icon(LucideIcons.send, size: 16),
                  width: 32,
                  height: 32,
                ),
              ),

              // Info button
              Positioned(
                bottom: 16,
                right: 16,
                child: ShadIconButton.outline(
                  onPressed: () {},
                  icon: const Icon(LucideIcons.info, size: 16),
                  width: 32,
                  height: 32,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// EV Charging Map Card
class _EVChargingMap extends StatefulWidget {
  final ShadMapController controller;

  const _EVChargingMap({required this.controller});

  @override
  State<_EVChargingMap> createState() => _EVChargingMapState();
}

class _EVChargingMapState extends State<_EVChargingMap> {
  int? selectedStation;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    // Create markers for EV stations
    final markers = <Marker>[
      for (var i = 0; i < evStations.length; i++)
        Marker(
          point: Geographic(lon: evStations[i].lng, lat: evStations[i].lat),
          size: const Size(36, 36),
          alignment: Alignment.center,
          child: GestureDetector(
            onTap: () {
              setState(() => selectedStation = i);
            },
            child: _EVMarker(
              type: evStations[i].type,
              available: evStations[i].available,
              isSelected: selectedStation == i,
            ),
          ),
        ),
    ];

    return ShadCard(
      padding: EdgeInsets.zero,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: theme.radius,
            child: ShadMap(
              controller: widget.controller,
              initialCenter: const Geographic(lon: -122.4194, lat: 37.7749),
              initialZoom: 12.5,
              children: [
                WidgetLayer(markers: markers),
              ],
            ),
          ),

          // Title overlay
          Positioned(
            top: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: theme.colorScheme.popover.withValues(alpha: 0.95),
                borderRadius: theme.radius,
                border: Border.all(color: theme.colorScheme.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    LucideIcons.zap,
                    size: 14,
                    color: Colors.green,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'EV CHARGING',
                    style: theme.textTheme.small.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Station details card
          if (selectedStation != null)
            Positioned(
              top: 60,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.popover,
                  borderRadius: theme.radius,
                  border: Border.all(color: theme.colorScheme.border),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: evStations[selectedStation!].available
                            ? Colors.green.withValues(alpha: 0.1)
                            : Colors.orange.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        evStations[selectedStation!].available
                            ? LucideIcons.check
                            : LucideIcons.clock,
                        color: evStations[selectedStation!].available
                            ? Colors.green
                            : Colors.orange,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Station ${selectedStation! + 1}',
                            style: theme.textTheme.small.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            evStations[selectedStation!].available
                                ? '${evStations[selectedStation!].type == 'fast' ? 'Fast' : 'Standard'} Charger - Available'
                                : '${evStations[selectedStation!].type == 'fast' ? 'Fast' : 'Standard'} Charger - In Use',
                            style: theme.textTheme.small.copyWith(
                              color: theme.colorScheme.mutedForeground,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ShadIconButton.outline(
                      onPressed: () {
                        setState(() {
                          selectedStation = null;
                        });
                      },
                      icon: const Icon(LucideIcons.x, size: 14),
                      width: 28,
                      height: 28,
                    ),
                  ],
                ),
              ),
            ),

          // San Francisco label
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'SAN FRANCISCO',
                style: theme.textTheme.large.copyWith(
                  color: theme.colorScheme.foreground.withValues(alpha: 0.5),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                ),
              ),
            ),
          ),

          // Attribution
          Positioned(
            bottom: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: theme.colorScheme.popover.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '© CARTO, © OpenStreetMap',
                    style: theme.textTheme.muted.copyWith(fontSize: 10),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    LucideIcons.info,
                    size: 12,
                    color: theme.colorScheme.mutedForeground,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Trending Map Card
class _TrendingMap extends StatefulWidget {
  final ShadMapController controller;

  const _TrendingMap({required this.controller});

  @override
  State<_TrendingMap> createState() => _TrendingMapState();
}

class _TrendingMapState extends State<_TrendingMap> {
  int? selectedSpot;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    // Create markers for trending spots
    final markers = <Marker>[
      for (var i = 0; i < trendingSpots.length; i++)
        Marker(
          point: Geographic(lon: trendingSpots[i].lng, lat: trendingSpots[i].lat),
          size: Size(
            40 + trendingSpots[i].trend * 30,
            40 + trendingSpots[i].trend * 30,
          ),
          alignment: Alignment.center,
          child: GestureDetector(
            onTap: () {
              setState(() => selectedSpot = i);
            },
            child: _TrendingMarker(
              trend: trendingSpots[i].trend,
              name: trendingSpots[i].name,
              isSelected: selectedSpot == i,
            ),
          ),
        ),
    ];

    return ShadCard(
      padding: EdgeInsets.zero,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: theme.radius,
            child: ShadMap(
              controller: widget.controller,
              initialCenter: const Geographic(lon: -73.9855, lat: 40.7580),
              initialZoom: 13,
              children: [
                WidgetLayer(markers: markers),
              ],
            ),
          ),

          // Title overlay
          Positioned(
            top: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: theme.colorScheme.popover.withValues(alpha: 0.95),
                borderRadius: theme.radius,
                border: Border.all(color: theme.colorScheme.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    LucideIcons.trendingUp,
                    size: 14,
                    color: Colors.orange,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'TRENDING',
                    style: theme.textTheme.small.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Selected spot info
          if (selectedSpot != null)
            Positioned(
              top: 60,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: theme.colorScheme.popover,
                  borderRadius: theme.radius,
                  border: Border.all(color: theme.colorScheme.border),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        LucideIcons.flame,
                        color: Colors.orange,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            trendingSpots[selectedSpot!].name,
                            style: theme.textTheme.small.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Row(
                            children: [
                              Icon(
                                LucideIcons.trendingUp,
                                size: 12,
                                color: Colors.orange,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${(trendingSpots[selectedSpot!].trend * 100).toInt()}% trending',
                                style: theme.textTheme.small.copyWith(
                                  color: theme.colorScheme.mutedForeground,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    ShadIconButton.outline(
                      onPressed: () {
                        setState(() {
                          selectedSpot = null;
                        });
                      },
                      icon: const Icon(LucideIcons.x, size: 14),
                      width: 28,
                      height: 28,
                    ),
                  ],
                ),
              ),
            ),

          // New York label
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'NEW YORK',
                style: theme.textTheme.large.copyWith(
                  color: theme.colorScheme.foreground.withValues(alpha: 0.5),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                ),
              ),
            ),
          ),

          // Attribution
          Positioned(
            bottom: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: theme.colorScheme.popover.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '© CARTO, © OpenStreetMap',
                    style: theme.textTheme.muted.copyWith(fontSize: 10),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    LucideIcons.info,
                    size: 12,
                    color: theme.colorScheme.mutedForeground,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Delivery Map Card
class _DeliveryMap extends StatelessWidget {
  final ShadMapController controller;

  const _DeliveryMap({required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    // Create markers for delivery start/end points
    final markers = <Marker>[
      Marker(
        point: deliveryRoute.first,
        size: const Size(32, 32),
        alignment: Alignment.center,
        child: const ShadMapCircleMarker(
          radius: 16,
          color: Colors.green,
          borderColor: Colors.white,
          borderWidth: 2,
        ),
      ),
      Marker(
        point: deliveryRoute.last,
        size: const Size(32, 32),
        alignment: Alignment.center,
        child: const ShadMapCircleMarker(
          radius: 16,
          color: Colors.blue,
          borderColor: Colors.white,
          borderWidth: 2,
        ),
      ),
    ];

    return ShadCard(
      padding: EdgeInsets.zero,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: theme.radius,
            child: ShadMap(
              controller: controller,
              initialCenter: const Geographic(lon: -0.110, lat: 51.512),
              initialZoom: 13,
              layers: [
                // Delivery route
                createShadMapRouteLayer(
                  points: deliveryRoute,
                  color: Colors.blue,
                  width: 5,
                ),
              ],
              children: [
                WidgetLayer(markers: markers),
              ],
            ),
          ),

          // Title overlay
          Positioned(
            top: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: theme.colorScheme.popover.withValues(alpha: 0.95),
                borderRadius: theme.radius,
                border: Border.all(color: theme.colorScheme.border),
              ),
              child: Text(
                'DELIVERY',
                style: theme.textTheme.small.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          // Store label
          Positioned(
            top: 100,
            left: 100,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: theme.colorScheme.popover.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'Store',
                style: theme.textTheme.small,
              ),
            ),
          ),

          // Home label
          Positioned(
            bottom: 100,
            right: 100,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: theme.colorScheme.popover.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'Home',
                style: theme.textTheme.small,
              ),
            ),
          ),

          // London label
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                'LONDON',
                style: theme.textTheme.h1.copyWith(
                  color: theme.colorScheme.foreground.withValues(alpha: 0.3),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 8,
                ),
              ),
            ),
          ),

          // Attribution
          Positioned(
            bottom: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: theme.colorScheme.popover.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '© CARTO, © OpenStreetMap',
                    style: theme.textTheme.muted.copyWith(fontSize: 10),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    LucideIcons.info,
                    size: 12,
                    color: theme.colorScheme.mutedForeground,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Helper Widgets

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final ShadThemeData theme;

  const _LegendItem({
    required this.color,
    required this.label,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: theme.textTheme.small.copyWith(
            color: theme.colorScheme.mutedForeground,
          ),
        ),
      ],
    );
  }
}

class _StatBadge extends StatelessWidget {
  final IconData icon;
  final String value;
  final String unit;
  final ShadThemeData theme;

  const _StatBadge({
    required this.icon,
    required this.value,
    required this.unit,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: theme.colorScheme.mutedForeground),
        const SizedBox(height: 2),
        Text(
          value,
          style: theme.textTheme.small.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          unit,
          style: theme.textTheme.small.copyWith(
            color: theme.colorScheme.mutedForeground,
            fontSize: 9,
          ),
        ),
      ],
    );
  }
}

class _EVMarker extends StatelessWidget {
  final String type;
  final bool available;
  final bool isSelected;

  const _EVMarker({
    required this.type,
    required this.available,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = available
        ? (type == 'fast' ? Colors.green : Colors.blue)
        : Colors.orange;

    return Container(
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? Colors.white : Colors.transparent,
          width: isSelected ? 3 : 0,
        ),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: color.withValues(alpha: 0.5),
                  blurRadius: 8,
                  spreadRadius: 2,
                ),
              ]
            : null,
      ),
      child: const Center(
        child: Icon(
          LucideIcons.zap,
          size: 16,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _TrendingMarker extends StatelessWidget {
  final double trend;
  final String name;
  final bool isSelected;

  const _TrendingMarker({
    required this.trend,
    required this.name,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = trend > 0.9
        ? Colors.pink
        : trend > 0.8
            ? Colors.orange
            : Colors.yellow;

    return Container(
      width: isSelected ? 24 + trend * 50 : 20 + trend * 40,
      height: isSelected ? 24 + trend * 50 : 20 + trend * 40,
      decoration: BoxDecoration(
        color: color.withValues(alpha: isSelected ? 0.4 : 0.3),
        shape: BoxShape.circle,
        border: isSelected ? Border.all(color: Colors.white, width: 2) : null,
      ),
      child: Center(
        child: Container(
          width: isSelected ? 20 : 16,
          height: isSelected ? 20 : 16,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: color.withValues(alpha: 0.6),
                      blurRadius: 10,
                      spreadRadius: 3,
                    ),
                  ]
                : null,
          ),
          child: const Icon(
            LucideIcons.trendingUp,
            size: 10,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
