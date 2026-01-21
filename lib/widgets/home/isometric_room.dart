import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'furniture_sprite.dart';

/// Set to true to use sprite-based rendering when assets are available
const bool useSpritesWhenAvailable = true;

class IsometricRoom extends StatelessWidget {
  final List<PlacedFurniture3D> furniture;
  final String? selectedFurnitureId;
  final Function(String)? onFurnitureTap;
  final Function(String, Offset)? onFurnitureDrag;

  const IsometricRoom({
    super.key,
    required this.furniture,
    this.selectedFurnitureId,
    this.onFurnitureTap,
    this.onFurnitureDrag,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          width: constraints.maxWidth,
          height: constraints.maxHeight,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color(0xFF87CEEB), // Sky blue
                const Color(0xFFB0E0E6), // Powder blue
              ],
            ),
          ),
          child: CustomPaint(
            painter: _RoomPainter(),
            child: Stack(
              children: [
                // Window
                Positioned(
                  top: 20,
                  left: constraints.maxWidth * 0.15,
                  child: _Window(),
                ),
                // Another window
                Positioned(
                  top: 20,
                  right: constraints.maxWidth * 0.15,
                  child: _Window(),
                ),
                // Furniture items
                ...furniture.map((item) => _FurnitureItem3D(
                      key: ValueKey(item.id),
                      furniture: item,
                      isSelected: item.id == selectedFurnitureId,
                      onTap: () => onFurnitureTap?.call(item.id),
                      onDragEnd: (offset) => onFurnitureDrag?.call(item.id, offset),
                      roomSize: Size(constraints.maxWidth, constraints.maxHeight),
                    )),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _RoomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final floorY = size.height * 0.45;

    // Back wall
    final wallPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFFFFF8E7), // Cream
          const Color(0xFFFFE4C4), // Bisque
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, floorY));

    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, floorY),
      wallPaint,
    );

    // Wall trim/baseboard
    final trimPaint = Paint()..color = const Color(0xFF8B4513);
    canvas.drawRect(
      Rect.fromLTWH(0, floorY - 8, size.width, 8),
      trimPaint,
    );

    // Floor with perspective
    final floorPath = Path();
    floorPath.moveTo(0, floorY);
    floorPath.lineTo(size.width, floorY);
    floorPath.lineTo(size.width, size.height);
    floorPath.lineTo(0, size.height);
    floorPath.close();

    final floorPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFFDEB887), // Burlywood
          const Color(0xFFD2691E), // Chocolate
        ],
      ).createShader(Rect.fromLTWH(0, floorY, size.width, size.height - floorY));

    canvas.drawPath(floorPath, floorPaint);

    // Floor wood planks
    final plankPaint = Paint()
      ..color = const Color(0xFFCD853F).withOpacity(0.3)
      ..strokeWidth = 1;

    for (int i = 0; i < 12; i++) {
      final y = floorY + (size.height - floorY) * i / 12;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        plankPaint,
      );
    }

    // Vertical wood grain lines
    for (int i = 0; i < 8; i++) {
      final x = size.width * i / 8;
      canvas.drawLine(
        Offset(x, floorY),
        Offset(x, size.height),
        plankPaint..color = const Color(0xFFCD853F).withOpacity(0.15),
      );
    }

    // Wall decoration - subtle pattern
    final patternPaint = Paint()
      ..color = const Color(0xFFDEB887).withOpacity(0.1)
      ..strokeWidth = 1;

    for (int i = 0; i < 20; i++) {
      for (int j = 0; j < 10; j++) {
        if ((i + j) % 2 == 0) {
          canvas.drawRect(
            Rect.fromLTWH(
              i * size.width / 20,
              j * floorY / 10,
              size.width / 20,
              floorY / 10,
            ),
            patternPaint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Window extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 100,
      decoration: BoxDecoration(
        color: const Color(0xFF87CEEB),
        border: Border.all(color: const Color(0xFF8B4513), width: 6),
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withOpacity(0.8),
                          const Color(0xFF87CEEB),
                        ],
                      ),
                      border: Border.all(color: const Color(0xFF8B4513), width: 2),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withOpacity(0.8),
                          const Color(0xFF87CEEB),
                        ],
                      ),
                      border: Border.all(color: const Color(0xFF8B4513), width: 2),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withOpacity(0.8),
                          const Color(0xFF87CEEB),
                        ],
                      ),
                      border: Border.all(color: const Color(0xFF8B4513), width: 2),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white.withOpacity(0.8),
                          const Color(0xFF87CEEB),
                        ],
                      ),
                      border: Border.all(color: const Color(0xFF8B4513), width: 2),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PlacedFurniture3D {
  final String id;
  final String furnitureId;
  final FurnitureType3D type;
  final double x; // 0-1 percentage
  final double y; // 0-1 percentage
  final int rotation; // 0, 90, 180, 270

  const PlacedFurniture3D({
    required this.id,
    required this.furnitureId,
    required this.type,
    required this.x,
    required this.y,
    this.rotation = 0,
  });

  PlacedFurniture3D copyWith({
    String? id,
    String? furnitureId,
    FurnitureType3D? type,
    double? x,
    double? y,
    int? rotation,
  }) {
    return PlacedFurniture3D(
      id: id ?? this.id,
      furnitureId: furnitureId ?? this.furnitureId,
      type: type ?? this.type,
      x: x ?? this.x,
      y: y ?? this.y,
      rotation: rotation ?? this.rotation,
    );
  }
}

enum FurnitureType3D {
  sofa,
  armchair,
  coffeeTable,
  diningTable,
  bed,
  desk,
  bookshelf,
  plant,
  floorLamp,
  rug,
  tv,
  cabinet,
  nightstand,
  dresser,
  wallArt,
}

class _FurnitureItem3D extends StatefulWidget {
  final PlacedFurniture3D furniture;
  final bool isSelected;
  final VoidCallback onTap;
  final Function(Offset) onDragEnd;
  final Size roomSize;

  const _FurnitureItem3D({
    super.key,
    required this.furniture,
    required this.isSelected,
    required this.onTap,
    required this.onDragEnd,
    required this.roomSize,
  });

  @override
  State<_FurnitureItem3D> createState() => _FurnitureItem3DState();
}

class _FurnitureItem3DState extends State<_FurnitureItem3D> {
  late Offset _position;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _updatePosition();
  }

  @override
  void didUpdateWidget(_FurnitureItem3D oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isDragging) {
      _updatePosition();
    }
  }

  void _updatePosition() {
    _position = Offset(
      widget.furniture.x * widget.roomSize.width,
      widget.furniture.y * widget.roomSize.height,
    );
  }

  @override
  Widget build(BuildContext context) {
    final furnitureWidget = _buildFurniture(widget.furniture.type);
    final size = _getFurnitureSize(widget.furniture.type);
    final rotationRadians = widget.furniture.rotation * 3.14159 / 180;

    return Positioned(
      left: _position.dx - size.width / 2,
      top: _position.dy - size.height / 2,
      child: GestureDetector(
        onTap: widget.onTap,
        onPanStart: (_) => setState(() => _isDragging = true),
        onPanUpdate: (details) {
          setState(() {
            _position += details.delta;
            // Clamp to room bounds
            _position = Offset(
              _position.dx.clamp(size.width / 2, widget.roomSize.width - size.width / 2),
              _position.dy.clamp(widget.roomSize.height * 0.45, widget.roomSize.height - size.height / 2),
            );
          });
        },
        onPanEnd: (_) {
          setState(() => _isDragging = false);
          widget.onDragEnd(Offset(
            _position.dx / widget.roomSize.width,
            _position.dy / widget.roomSize.height,
          ));
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: widget.isSelected
              ? BoxDecoration(
                  border: Border.all(color: Colors.blue, width: 3),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.3),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                )
              : null,
          child: AnimatedRotation(
            turns: widget.furniture.rotation / 360,
            duration: const Duration(milliseconds: 300),
            child: furnitureWidget,
          ),
        ),
      ),
    );
  }

  Size _getFurnitureSize(FurnitureType3D type) {
    // Use sprite sizes when sprite mode is enabled
    if (useSpritesWhenAvailable) {
      return FurnitureSpriteConfig.getSpriteSize(type);
    }

    // Fallback widget sizes
    switch (type) {
      case FurnitureType3D.sofa:
        return const Size(120, 70);
      case FurnitureType3D.armchair:
        return const Size(60, 55);
      case FurnitureType3D.coffeeTable:
        return const Size(70, 40);
      case FurnitureType3D.diningTable:
        return const Size(100, 60);
      case FurnitureType3D.bed:
        return const Size(100, 80);
      case FurnitureType3D.desk:
        return const Size(90, 50);
      case FurnitureType3D.bookshelf:
        return const Size(80, 100);
      case FurnitureType3D.plant:
        return const Size(40, 60);
      case FurnitureType3D.floorLamp:
        return const Size(30, 80);
      case FurnitureType3D.rug:
        return const Size(100, 60);
      case FurnitureType3D.tv:
        return const Size(80, 50);
      case FurnitureType3D.cabinet:
        return const Size(70, 60);
      case FurnitureType3D.nightstand:
        return const Size(40, 40);
      case FurnitureType3D.dresser:
        return const Size(80, 60);
      case FurnitureType3D.wallArt:
        return const Size(50, 40);
    }
  }

  Widget _buildFurniture(FurnitureType3D type) {
    // Get the fallback widget
    Widget fallbackWidget;
    switch (type) {
      case FurnitureType3D.sofa:
        fallbackWidget = _Sofa3D();
      case FurnitureType3D.armchair:
        fallbackWidget = _Armchair3D();
      case FurnitureType3D.coffeeTable:
        fallbackWidget = _CoffeeTable3D();
      case FurnitureType3D.diningTable:
        fallbackWidget = _DiningTable3D();
      case FurnitureType3D.bed:
        fallbackWidget = _Bed3D();
      case FurnitureType3D.desk:
        fallbackWidget = _Desk3D();
      case FurnitureType3D.bookshelf:
        fallbackWidget = _Bookshelf3D();
      case FurnitureType3D.plant:
        fallbackWidget = _Plant3D();
      case FurnitureType3D.floorLamp:
        fallbackWidget = _FloorLamp3D();
      case FurnitureType3D.rug:
        fallbackWidget = _Rug3D();
      case FurnitureType3D.tv:
        fallbackWidget = _TV3D();
      case FurnitureType3D.cabinet:
        fallbackWidget = _Cabinet3D();
      case FurnitureType3D.nightstand:
        fallbackWidget = _Nightstand3D();
      case FurnitureType3D.dresser:
        fallbackWidget = _Dresser3D();
      case FurnitureType3D.wallArt:
        fallbackWidget = _WallArt3D();
    }

    // Use sprite-based rendering when enabled
    if (useSpritesWhenAvailable) {
      final size = FurnitureSpriteConfig.getSpriteSize(type);
      return FurnitureSprite(
        type: type,
        width: size.width,
        height: size.height,
        fallbackWidget: fallbackWidget,
      );
    }

    return fallbackWidget;
  }
}

// 3D-style Furniture Widgets
class _Sofa3D extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 70,
      child: Stack(
        children: [
          // Shadow
          Positioned(
            bottom: 0,
            left: 5,
            right: 5,
            child: Container(
              height: 10,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
          ),
          // Sofa base
          Positioned(
            bottom: 5,
            left: 0,
            right: 0,
            child: Container(
              height: 35,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF4A90D9),
                    const Color(0xFF357ABD),
                  ],
                ),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    offset: const Offset(2, 2),
                    blurRadius: 4,
                  ),
                ],
              ),
            ),
          ),
          // Sofa back
          Positioned(
            top: 0,
            left: 5,
            right: 5,
            child: Container(
              height: 35,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF5BA0E9),
                    const Color(0xFF4A90D9),
                  ],
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
            ),
          ),
          // Cushions
          Positioned(
            top: 25,
            left: 8,
            child: Container(
              width: 32,
              height: 25,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF6AB0F9),
                    const Color(0xFF4A90D9),
                  ],
                ),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
          Positioned(
            top: 25,
            left: 44,
            child: Container(
              width: 32,
              height: 25,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF6AB0F9),
                    const Color(0xFF4A90D9),
                  ],
                ),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
          Positioned(
            top: 25,
            right: 8,
            child: Container(
              width: 32,
              height: 25,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF6AB0F9),
                    const Color(0xFF4A90D9),
                  ],
                ),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
          // Armrests
          Positioned(
            top: 15,
            left: 0,
            child: Container(
              width: 12,
              height: 45,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    const Color(0xFF357ABD),
                    const Color(0xFF4A90D9),
                  ],
                ),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
          Positioned(
            top: 15,
            right: 0,
            child: Container(
              width: 12,
              height: 45,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    const Color(0xFF4A90D9),
                    const Color(0xFF357ABD),
                  ],
                ),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Armchair3D extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 55,
      child: Stack(
        children: [
          // Shadow
          Positioned(
            bottom: 0,
            left: 5,
            right: 5,
            child: Container(
              height: 8,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
          ),
          // Chair base
          Positioned(
            bottom: 5,
            left: 8,
            right: 8,
            child: Container(
              height: 25,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFFE07B39),
                    const Color(0xFFCD6B2D),
                  ],
                ),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
          // Chair back
          Positioned(
            top: 0,
            left: 10,
            right: 10,
            child: Container(
              height: 30,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFFF08B49),
                    const Color(0xFFE07B39),
                  ],
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
              ),
            ),
          ),
          // Armrests
          Positioned(
            top: 12,
            left: 0,
            child: Container(
              width: 12,
              height: 35,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    const Color(0xFFCD6B2D),
                    const Color(0xFFE07B39),
                  ],
                ),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          Positioned(
            top: 12,
            right: 0,
            child: Container(
              width: 12,
              height: 35,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    const Color(0xFFE07B39),
                    const Color(0xFFCD6B2D),
                  ],
                ),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CoffeeTable3D extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 40,
      child: Stack(
        children: [
          // Shadow
          Positioned(
            bottom: 0,
            left: 8,
            right: 8,
            child: Container(
              height: 6,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 6,
                  ),
                ],
              ),
            ),
          ),
          // Legs
          Positioned(bottom: 2, left: 8, child: _TableLeg()),
          Positioned(bottom: 2, right: 8, child: _TableLeg()),
          // Table top
          Positioned(
            top: 5,
            left: 0,
            right: 0,
            child: Container(
              height: 18,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFFD2B48C),
                    const Color(0xFFC4A574),
                  ],
                ),
                borderRadius: BorderRadius.circular(4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    offset: const Offset(0, 2),
                    blurRadius: 4,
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

class _TableLeg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 6,
      height: 18,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            const Color(0xFFA0522D),
            const Color(0xFF8B4513),
          ],
        ),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}

class _DiningTable3D extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 60,
      child: Stack(
        children: [
          // Shadow
          Positioned(
            bottom: 0,
            left: 10,
            right: 10,
            child: Container(
              height: 8,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                  ),
                ],
              ),
            ),
          ),
          // Legs
          Positioned(bottom: 3, left: 10, child: Container(width: 8, height: 25, decoration: BoxDecoration(color: const Color(0xFF8B4513), borderRadius: BorderRadius.circular(2)))),
          Positioned(bottom: 3, right: 10, child: Container(width: 8, height: 25, decoration: BoxDecoration(color: const Color(0xFF8B4513), borderRadius: BorderRadius.circular(2)))),
          // Table top
          Positioned(
            top: 10,
            left: 0,
            right: 0,
            child: Container(
              height: 22,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFFDEB887),
                    const Color(0xFFD2B48C),
                  ],
                ),
                borderRadius: BorderRadius.circular(6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    offset: const Offset(0, 3),
                    blurRadius: 6,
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

class _Bed3D extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 80,
      child: Stack(
        children: [
          // Shadow
          Positioned(
            bottom: 0,
            left: 5,
            right: 5,
            child: Container(
              height: 10,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                  ),
                ],
              ),
            ),
          ),
          // Bed frame
          Positioned(
            bottom: 5,
            left: 0,
            right: 0,
            child: Container(
              height: 45,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFFFFFFFF),
                    const Color(0xFFF5F5F5),
                  ],
                ),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: const Color(0xFF8B4513), width: 3),
              ),
            ),
          ),
          // Headboard
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 35,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFFA0522D),
                    const Color(0xFF8B4513),
                  ],
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
            ),
          ),
          // Pillow
          Positioned(
            top: 30,
            left: 8,
            right: 8,
            child: Container(
              height: 18,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFFFFFAF0),
                    const Color(0xFFF5F5DC),
                  ],
                ),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Desk3D extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      height: 50,
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 8,
            right: 8,
            child: Container(
              height: 6,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 6)],
              ),
            ),
          ),
          Positioned(bottom: 2, left: 5, child: Container(width: 6, height: 22, decoration: BoxDecoration(color: const Color(0xFF5C4033), borderRadius: BorderRadius.circular(2)))),
          Positioned(bottom: 2, right: 5, child: Container(width: 6, height: 22, decoration: BoxDecoration(color: const Color(0xFF5C4033), borderRadius: BorderRadius.circular(2)))),
          Positioned(
            top: 8,
            left: 0,
            right: 0,
            child: Container(
              height: 18,
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [const Color(0xFF8B7355), const Color(0xFF725D42)]),
                borderRadius: BorderRadius.circular(4),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2), offset: const Offset(0, 2), blurRadius: 4)],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Bookshelf3D extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 100,
      child: Stack(
        children: [
          // Main frame
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  const Color(0xFF8B4513),
                  const Color(0xFFA0522D),
                  const Color(0xFF8B4513),
                ],
              ),
              borderRadius: BorderRadius.circular(4),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  offset: const Offset(3, 3),
                  blurRadius: 6,
                ),
              ],
            ),
          ),
          // Shelves with books
          Positioned(top: 5, left: 5, right: 5, child: _BookRow(colors: [Colors.red[700]!, Colors.blue[700]!, Colors.green[700]!, Colors.orange[700]!])),
          Positioned(top: 30, left: 5, right: 5, child: _BookRow(colors: [Colors.purple[700]!, Colors.teal[700]!, Colors.brown[700]!, Colors.indigo[700]!])),
          Positioned(top: 55, left: 5, right: 5, child: _BookRow(colors: [Colors.pink[700]!, Colors.cyan[700]!, Colors.amber[700]!, Colors.lime[700]!])),
          // Shelves
          Positioned(top: 25, left: 3, right: 3, child: Container(height: 4, color: const Color(0xFF5C4033))),
          Positioned(top: 50, left: 3, right: 3, child: Container(height: 4, color: const Color(0xFF5C4033))),
          Positioned(top: 75, left: 3, right: 3, child: Container(height: 4, color: const Color(0xFF5C4033))),
        ],
      ),
    );
  }
}

class _BookRow extends StatelessWidget {
  final List<Color> colors;
  const _BookRow({required this.colors});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: colors.map((c) => Container(
        width: 12,
        height: 20,
        decoration: BoxDecoration(
          color: c,
          borderRadius: BorderRadius.circular(1),
        ),
      )).toList(),
    );
  }
}

class _Plant3D extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 60,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Shadow
          Positioned(
            bottom: 0,
            child: Container(
              width: 30,
              height: 6,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 6)],
              ),
            ),
          ),
          // Pot
          Positioned(
            bottom: 3,
            child: Container(
              width: 30,
              height: 25,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [const Color(0xFFB87333), const Color(0xFFCD7F32), const Color(0xFFB87333)],
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(6),
                  bottomRight: Radius.circular(6),
                ),
              ),
            ),
          ),
          // Plant leaves
          Positioned(
            top: 0,
            child: CustomPaint(
              size: const Size(40, 35),
              painter: _PlantPainter(),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlantPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Draw leaves
    void drawLeaf(Offset start, Offset end, double width) {
      final path = Path();
      final control1 = Offset(start.dx + (end.dx - start.dx) * 0.3, start.dy - 10);
      final control2 = Offset(start.dx + (end.dx - start.dx) * 0.7, end.dy + 5);

      path.moveTo(start.dx, start.dy);
      path.quadraticBezierTo(control1.dx - width / 2, control1.dy, end.dx, end.dy);
      path.quadraticBezierTo(control2.dx + width / 2, control2.dy, start.dx, start.dy);

      paint.color = const Color(0xFF228B22);
      canvas.drawPath(path, paint);
    }

    final center = Offset(size.width / 2, size.height);
    drawLeaf(center, Offset(size.width * 0.2, 5), 8);
    drawLeaf(center, Offset(size.width * 0.5, 0), 8);
    drawLeaf(center, Offset(size.width * 0.8, 5), 8);
    drawLeaf(center, Offset(size.width * 0.3, 10), 6);
    drawLeaf(center, Offset(size.width * 0.7, 10), 6);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FloorLamp3D extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 80,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Shadow
          Positioned(
            bottom: 0,
            child: Container(
              width: 25,
              height: 5,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 5)],
              ),
            ),
          ),
          // Base
          Positioned(
            bottom: 2,
            child: Container(
              width: 25,
              height: 6,
              decoration: BoxDecoration(
                color: const Color(0xFF2F2F2F),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
          // Pole
          Positioned(
            bottom: 8,
            child: Container(
              width: 4,
              height: 50,
              color: const Color(0xFF2F2F2F),
            ),
          ),
          // Lampshade
          Positioned(
            top: 0,
            child: Container(
              width: 28,
              height: 25,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [const Color(0xFFFFF8DC), const Color(0xFFFFE4B5)],
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  topRight: Radius.circular(4),
                  bottomLeft: Radius.circular(14),
                  bottomRight: Radius.circular(14),
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFD700).withOpacity(0.5),
                    blurRadius: 15,
                    spreadRadius: 5,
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

class _Rug3D extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 60,
      decoration: BoxDecoration(
        gradient: RadialGradient(
          colors: [
            const Color(0xFF8B0000),
            const Color(0xFFB22222),
            const Color(0xFF8B0000),
          ],
        ),
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
          ),
        ],
      ),
      child: CustomPaint(
        painter: _RugPatternPainter(),
      ),
    );
  }
}

class _RugPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFD700).withOpacity(0.6)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Border pattern
    canvas.drawRect(
      Rect.fromLTWH(8, 8, size.width - 16, size.height - 16),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(12, 12, size.width - 24, size.height - 24),
      paint..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TV3D extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 50,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Stand
          Positioned(
            bottom: 0,
            child: Container(
              width: 30,
              height: 8,
              decoration: BoxDecoration(
                color: const Color(0xFF2F2F2F),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          // Screen
          Positioned(
            top: 0,
            child: Container(
              width: 75,
              height: 42,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    const Color(0xFF1a1a2e),
                    const Color(0xFF16213e),
                  ],
                ),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: const Color(0xFF2F2F2F), width: 3),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF4169E1).withOpacity(0.3),
                    blurRadius: 10,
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

class _Cabinet3D extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 60,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [const Color(0xFFDEB887), const Color(0xFFD2B48C)],
        ),
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            offset: const Offset(3, 3),
            blurRadius: 6,
          ),
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 4),
          // Top drawer
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 22,
            decoration: BoxDecoration(
              color: const Color(0xFFC4A574),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Center(
              child: Container(width: 15, height: 4, decoration: BoxDecoration(color: const Color(0xFF8B4513), borderRadius: BorderRadius.circular(2))),
            ),
          ),
          const SizedBox(height: 4),
          // Bottom drawer
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 22,
            decoration: BoxDecoration(
              color: const Color(0xFFC4A574),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Center(
              child: Container(width: 15, height: 4, decoration: BoxDecoration(color: const Color(0xFF8B4513), borderRadius: BorderRadius.circular(2))),
            ),
          ),
        ],
      ),
    );
  }
}

class _Nightstand3D extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [const Color(0xFFDEB887), const Color(0xFFD2B48C)],
        ),
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.3), offset: const Offset(2, 2), blurRadius: 4),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 14,
            decoration: BoxDecoration(color: const Color(0xFFC4A574), borderRadius: BorderRadius.circular(2)),
            child: Center(child: Container(width: 10, height: 3, decoration: BoxDecoration(color: const Color(0xFF8B4513), borderRadius: BorderRadius.circular(1)))),
          ),
        ],
      ),
    );
  }
}

class _Dresser3D extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 60,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [const Color(0xFFFFFFFF), const Color(0xFFF5F5F5)],
        ),
        borderRadius: BorderRadius.circular(4),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), offset: const Offset(3, 3), blurRadius: 6)],
      ),
      child: Column(
        children: [
          // Mirror
          Container(
            margin: const EdgeInsets.all(4),
            height: 25,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.white.withOpacity(0.9), const Color(0xFFE0E0E0)],
              ),
              borderRadius: BorderRadius.circular(2),
              border: Border.all(color: const Color(0xFF8B4513), width: 2),
            ),
          ),
          // Drawers
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(width: 30, height: 18, decoration: BoxDecoration(color: const Color(0xFFE8E8E8), borderRadius: BorderRadius.circular(2))),
              Container(width: 30, height: 18, decoration: BoxDecoration(color: const Color(0xFFE8E8E8), borderRadius: BorderRadius.circular(2))),
            ],
          ),
        ],
      ),
    );
  }
}

class _WallArt3D extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAF0),
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: const Color(0xFF8B4513), width: 4),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.3), offset: const Offset(2, 2), blurRadius: 6),
        ],
      ),
      child: Center(
        child: Container(
          width: 35,
          height: 25,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [const Color(0xFF87CEEB), const Color(0xFF90EE90), const Color(0xFF228B22)],
              stops: const [0.0, 0.6, 1.0],
            ),
          ),
        ),
      ),
    );
  }
}
