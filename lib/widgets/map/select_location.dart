import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:thelivry_mobile_app/providers/cached_address.dart';
import 'package:thelivry_mobile_app/widgets/appbar/appbar_wt.dart';
import 'package:thelivry_mobile_app/widgets/empty_state/empty_state.dart';
import 'package:thelivry_mobile_app/widgets/map/select_location_item.dart';
import 'package:thelivry_mobile_app/widgets/input/input.dart';
import 'package:geolocator/geolocator.dart';

class SelectLocation extends ConsumerStatefulWidget {
  final Function(String address, List<double> coordinates) onLocationSelect;
  const SelectLocation({super.key, required this.onLocationSelect});

  @override
  ConsumerState<SelectLocation> createState() => _SelectLocationState();
}

class _SelectLocationState extends ConsumerState<SelectLocation> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;

  // Track latest search to ignore stale responses
  int _searchSeq = 0;

  bool _isLoading = false;
  String? _error;
  List<_PlaceResult> _results = [];

  static const String _mapboxAccessToken =
      String.fromEnvironment('ACCESS_TOKEN');

  void safeSetState(VoidCallback fn) {
    if (!mounted) return;
    setState(fn);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();

    if (value.trim().length < 2) {
      safeSetState(() {
        _results = [];
        _error = null;
        _isLoading = false;
      });
      return;
    }

    // Invalidate older searches and debounce
    final token = ++_searchSeq;
    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (!mounted) return;
      _searchPlaces(value.trim(), token);
    });
  }

  Future<void> _searchPlaces(String query, int token) async {
    if (_mapboxAccessToken.isEmpty) {
      if (!mounted || token != _searchSeq) return;
      safeSetState(() {
        _error =
            'Mapbox access token not set. Pass --dart-define=MAPBOX_ACCESS_TOKEN=your_token.';
        _results = [];
        _isLoading = false;
      });
      return;
    }

    safeSetState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final encodedQuery = Uri.encodeComponent(query);
      final uri = Uri.parse(
          'https://api.mapbox.com/geocoding/v5/mapbox.places/$encodedQuery.json'
          '?access_token=$_mapboxAccessToken'
          '&limit=10'
          '&country=ng'
          '&types=poi,address,place,locality,neighborhood'
          '&language=en');

      final response = await http.get(uri);
      if (!mounted || token != _searchSeq) return;

      if (response.statusCode != 200) {
        safeSetState(() {
          _error = 'Search failed (${response.statusCode}). Please try again.';
          _results = [];
          _isLoading = false;
        });
        return;
      }

      final data = json.decode(response.body) as Map<String, dynamic>;
      final features = (data['features'] as List?) ?? [];

      final parsed = <_PlaceResult>[];
      for (final f in features) {
        final map = f as Map<String, dynamic>;
        final placeName = (map['place_name'] ?? '') as String;
        final title = (map['text'] ?? '') as String;
        final center = (map['center'] as List?)?.cast<num>();

        if (placeName.isEmpty ||
            title.isEmpty ||
            center == null ||
            center.length < 2) {
          continue;
        }

        final lon = center[0].toDouble();
        final lat = center[1].toDouble();

        parsed.add(
          _PlaceResult(
            title: title,
            fullAddress: placeName,
            coordinates: [lat, lon],
          ),
        );
      }

      if (!mounted || token != _searchSeq) return;
      safeSetState(() {
        _results = parsed;
        _isLoading = false;
        _error = null;
      });
    } catch (e) {
      if (!mounted || token != _searchSeq) return;
      safeSetState(() {
        _error = 'Something went wrong. Please try again.';
        _results = [];
        _isLoading = false;
      });
    }
  }

  Future<void> _useCurrentLocation() async {
    if (_mapboxAccessToken.isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Mapbox access token not set.')),
      );
      return;
    }

    try {
      // Check service and permissions
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Enable Location Services to continue.')),
        );
        return;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Location permission is required.')),
        );
        return;
      }

      safeSetState(() {
        _isLoading = true;
        _error = null;
      });

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      final lat = pos.latitude;
      final lon = pos.longitude;

      final uri = Uri.parse(
        'https://api.mapbox.com/geocoding/v5/mapbox.places/$lon,$lat.json'
        '?access_token=$_mapboxAccessToken'
        '&limit=1'
        '&language=en',
      );

      final res = await http.get(uri);
      if (!mounted) return;

      if (res.statusCode != 200) {
        safeSetState(() {
          _isLoading = false;
          _error = 'Reverse geocoding failed (${res.statusCode}).';
        });
        return;
      }

      final data = json.decode(res.body) as Map<String, dynamic>;
      final features = (data['features'] as List?) ?? [];
      String address;
      if (features.isNotEmpty) {
        address =
            (features.first as Map<String, dynamic>)['place_name'] as String? ??
                '${lat.toStringAsFixed(6)}, ${lon.toStringAsFixed(6)}';
      } else {
        address = '${lat.toStringAsFixed(6)}, ${lon.toStringAsFixed(6)}';
      }

      // Optionally show in input
      _controller.text = address;

      // Cache and select
      final cache = ref.read(cachedAddressProvider.notifier);
      cache.saveNew(
        SavedAddress(address: address, coordinates: [lat, lon]),
      );

      safeSetState(() {
        _isLoading = false;
      });

      Navigator.pop(context);
      widget.onLocationSelect(address, [lat, lon]);
    } catch (e) {
      if (!mounted) return;
      safeSetState(() {
        _isLoading = false;
        _error = 'Could not get current location.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWithTitle(
        title: "Set Location",
        leadingIcon: const Icon(
          Icons.close,
          size: 24,
          color: Color(0xFF5A5E5A),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Column(
            spacing: 30,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Input(
                  controller: _controller,
                  onChanged: _onQueryChanged,
                  hintText: 'Pickup Location',
                  fillColor: Colors.grey.shade100,
                  suffixIcon: IconButton(
                    onPressed: _useCurrentLocation, // Use current location
                    icon: const HugeIcon(
                      size: 24,
                      color: Color(0xFF5A5E5A),
                      icon: HugeIcons.strokeRoundedMapsLocation02,
                    ),
                  ),
                ),
              ),
              Expanded(child: _buildResults()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResults() {
    final isQueryEmpty = _controller.text.trim().isEmpty;

    // When search is empty, show cached/saved addresses (if any)
    if (isQueryEmpty) {
      final saved = ref.watch(cachedAddressProvider); // List<SavedAddress>

      if (saved.isEmpty) {
        // return const SizedBox.shrink();
        // Or show a hint:
        return const Center(
          child: EmptyState(
            message: 'No saved locations yet.',
          ),
        );
      }
      return ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        itemCount: saved.length + 1, // +1 for header row
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          if (index == saved.length) {
            return Center(
              child: TextButton(
                onPressed: () =>
                    ref.read(cachedAddressProvider.notifier).clear(),
                child: const Text('Clear'),
              ),
            );
          }

          final item = saved[index];
          final title = _addressToTitle(item.address);

          return SelectLocationItem(
            title: title,
            subtitle: item.address,
            onTap: () {
              _debounce?.cancel();
              _searchSeq++; // invalidate in-flight requests

              Navigator.pop(context);
              widget.onLocationSelect(item.address, item.coordinates);
            },
          );
        },
      );
    }

    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            _error!,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.red),
          ),
        ),
      );
    }

    if (_controller.text.trim().length >= 2 && _results.isEmpty) {
      return const Center(child: EmptyState(message: 'No results found.'));
    }

    if (_results.isEmpty) {
      return const SizedBox.shrink();
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      itemCount: _results.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final item = _results[index];
        return SelectLocationItem(
          title: item.title,
          subtitle: item.fullAddress,
          onTap: () async {
            _debounce?.cancel();
            _searchSeq++; // invalidate in-flight requests

            final cache = ref.read(cachedAddressProvider.notifier);
            cache.saveNew(
              SavedAddress(
                address: item.fullAddress,
                coordinates: item.coordinates,
              ),
            );

            Navigator.pop(context);
            widget.onLocationSelect(item.fullAddress, item.coordinates);
          },
        );
      },
    );
  }

  String _addressToTitle(String address) {
    final i = address.indexOf(',');
    return i == -1 ? address : address.substring(0, i).trim();
  }
}

class _PlaceResult {
  final String title;
  final String fullAddress;
  final List<double> coordinates; // [lat, lon]

  _PlaceResult({
    required this.title,
    required this.fullAddress,
    required this.coordinates,
  });
}
