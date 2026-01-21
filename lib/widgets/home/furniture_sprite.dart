import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'isometric_room.dart';

/// Maps furniture types to their sprite asset paths
class FurnitureSpriteConfig {
  static const Map<FurnitureType3D, String> spriteAssets = {
    FurnitureType3D.sofa: 'assets/sprites/furniture/sofa_blue.png',
    FurnitureType3D.armchair: 'assets/sprites/furniture/armchair_orange.png',
    FurnitureType3D.coffeeTable: 'assets/sprites/furniture/coffee_table.png',
    FurnitureType3D.diningTable: 'assets/sprites/furniture/dining_table.png',
    FurnitureType3D.bed: 'assets/sprites/furniture/bed_double.png',
    FurnitureType3D.desk: 'assets/sprites/furniture/desk.png',
    FurnitureType3D.bookshelf: 'assets/sprites/furniture/bookshelf.png',
    FurnitureType3D.plant: 'assets/sprites/furniture/plant_large.png',
    FurnitureType3D.floorLamp: 'assets/sprites/furniture/floor_lamp.png',
    FurnitureType3D.rug: 'assets/sprites/furniture/rug_red.png',
    FurnitureType3D.tv: 'assets/sprites/furniture/tv_stand.png',
    FurnitureType3D.cabinet: 'assets/sprites/furniture/kitchen_cabinet.png',
    FurnitureType3D.nightstand: 'assets/sprites/furniture/nightstand.png',
    FurnitureType3D.dresser: 'assets/sprites/furniture/dresser.png',
    FurnitureType3D.wallArt: 'assets/sprites/furniture/painting.png',
  };

  /// Sprite display sizes (width, height) for each furniture type
  static const Map<FurnitureType3D, Size> spriteSizes = {
    FurnitureType3D.sofa: Size(140, 90),
    FurnitureType3D.armchair: Size(80, 75),
    FurnitureType3D.coffeeTable: Size(90, 55),
    FurnitureType3D.diningTable: Size(120, 80),
    FurnitureType3D.bed: Size(130, 100),
    FurnitureType3D.desk: Size(110, 70),
    FurnitureType3D.bookshelf: Size(100, 120),
    FurnitureType3D.plant: Size(60, 80),
    FurnitureType3D.floorLamp: Size(50, 100),
    FurnitureType3D.rug: Size(120, 80),
    FurnitureType3D.tv: Size(100, 70),
    FurnitureType3D.cabinet: Size(90, 80),
    FurnitureType3D.nightstand: Size(60, 55),
    FurnitureType3D.dresser: Size(100, 80),
    FurnitureType3D.wallArt: Size(70, 55),
  };

  static String getSpritePath(FurnitureType3D type) {
    return spriteAssets[type] ?? 'assets/sprites/furniture/placeholder.png';
  }

  static Size getSpriteSize(FurnitureType3D type) {
    return spriteSizes[type] ?? const Size(80, 80);
  }
}

/// Checks if a sprite asset exists
class SpriteAssetChecker {
  static final Map<String, bool> _cache = {};

  static Future<bool> assetExists(String path) async {
    if (_cache.containsKey(path)) {
      return _cache[path]!;
    }

    try {
      await rootBundle.load(path);
      _cache[path] = true;
      return true;
    } catch (e) {
      _cache[path] = false;
      return false;
    }
  }

  static void clearCache() {
    _cache.clear();
  }
}

/// A widget that renders furniture as a sprite image with fallback
class FurnitureSprite extends StatefulWidget {
  final FurnitureType3D type;
  final double? width;
  final double? height;
  final Widget? fallbackWidget;
  final BoxFit fit;

  const FurnitureSprite({
    super.key,
    required this.type,
    this.width,
    this.height,
    this.fallbackWidget,
    this.fit = BoxFit.contain,
  });

  @override
  State<FurnitureSprite> createState() => _FurnitureSpriteState();
}

class _FurnitureSpriteState extends State<FurnitureSprite> {
  bool _assetExists = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _checkAsset();
  }

  @override
  void didUpdateWidget(FurnitureSprite oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.type != widget.type) {
      _checkAsset();
    }
  }

  Future<void> _checkAsset() async {
    final path = FurnitureSpriteConfig.getSpritePath(widget.type);
    final exists = await SpriteAssetChecker.assetExists(path);
    if (mounted) {
      setState(() {
        _assetExists = exists;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = FurnitureSpriteConfig.getSpriteSize(widget.type);
    final displayWidth = widget.width ?? size.width;
    final displayHeight = widget.height ?? size.height;

    if (_isLoading) {
      return SizedBox(
        width: displayWidth,
        height: displayHeight,
        child: const Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    if (_assetExists) {
      final path = FurnitureSpriteConfig.getSpritePath(widget.type);
      return Image.asset(
        path,
        width: displayWidth,
        height: displayHeight,
        fit: widget.fit,
        errorBuilder: (context, error, stackTrace) {
          return widget.fallbackWidget ?? _buildPlaceholder(displayWidth, displayHeight);
        },
      );
    }

    return widget.fallbackWidget ?? _buildPlaceholder(displayWidth, displayHeight);
  }

  Widget _buildPlaceholder(double width, double height) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.3),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.withOpacity(0.5)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            _getIconForType(widget.type),
            size: 24,
            color: Colors.grey[600],
          ),
          const SizedBox(height: 4),
          Text(
            widget.type.name,
            style: TextStyle(
              fontSize: 10,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  IconData _getIconForType(FurnitureType3D type) {
    switch (type) {
      case FurnitureType3D.sofa:
        return Icons.weekend;
      case FurnitureType3D.armchair:
        return Icons.chair;
      case FurnitureType3D.coffeeTable:
        return Icons.table_bar;
      case FurnitureType3D.diningTable:
        return Icons.table_restaurant;
      case FurnitureType3D.bed:
        return Icons.bed;
      case FurnitureType3D.desk:
        return Icons.desk;
      case FurnitureType3D.bookshelf:
        return Icons.menu_book;
      case FurnitureType3D.plant:
        return Icons.local_florist;
      case FurnitureType3D.floorLamp:
        return Icons.lightbulb;
      case FurnitureType3D.rug:
        return Icons.square;
      case FurnitureType3D.tv:
        return Icons.tv;
      case FurnitureType3D.cabinet:
        return Icons.kitchen;
      case FurnitureType3D.nightstand:
        return Icons.nightlight;
      case FurnitureType3D.dresser:
        return Icons.checkroom;
      case FurnitureType3D.wallArt:
        return Icons.image;
    }
  }
}

/// Room background sprite loader
class RoomBackgroundSprite extends StatefulWidget {
  final String roomType; // 'living', 'bedroom', 'kitchen', 'bathroom'
  final BoxFit fit;

  const RoomBackgroundSprite({
    super.key,
    required this.roomType,
    this.fit = BoxFit.cover,
  });

  @override
  State<RoomBackgroundSprite> createState() => _RoomBackgroundSpriteState();
}

class _RoomBackgroundSpriteState extends State<RoomBackgroundSprite> {
  bool _assetExists = false;
  bool _isLoading = true;

  String get _assetPath => 'assets/sprites/rooms/room_${widget.roomType}.png';

  @override
  void initState() {
    super.initState();
    _checkAsset();
  }

  @override
  void didUpdateWidget(RoomBackgroundSprite oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.roomType != widget.roomType) {
      _checkAsset();
    }
  }

  Future<void> _checkAsset() async {
    final exists = await SpriteAssetChecker.assetExists(_assetPath);
    if (mounted) {
      setState(() {
        _assetExists = exists;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF87CEEB),
              const Color(0xFFB0E0E6),
            ],
          ),
        ),
      );
    }

    if (_assetExists) {
      return Image.asset(
        _assetPath,
        fit: widget.fit,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (context, error, stackTrace) {
          return _buildFallbackRoom();
        },
      );
    }

    return _buildFallbackRoom();
  }

  Widget _buildFallbackRoom() {
    // Return the painted room as fallback
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF87CEEB),
            const Color(0xFFB0E0E6),
          ],
        ),
      ),
    );
  }
}
