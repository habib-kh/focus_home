import 'package:flutter/material.dart';
import '../../models/home/room.dart';
import '../../models/home/furniture_item.dart';
import '../../models/shop/shop_item.dart';

class RoomCanvas extends StatelessWidget {
  final Room room;
  final bool isEditMode;
  final String? selectedItemId;
  final Function(String instanceId)? onItemTap;
  final Function(String instanceId, int gridX, int gridY)? onItemMoved;

  const RoomCanvas({
    super.key,
    required this.room,
    this.isEditMode = false,
    this.selectedItemId,
    this.onItemTap,
    this.onItemMoved,
  });

  Color _parseColor(String hexColor) {
    hexColor = hexColor.replaceFirst('#', '');
    return Color(int.parse('FF$hexColor', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cellWidth = constraints.maxWidth / room.gridWidth;
        final cellHeight = constraints.maxHeight / room.gridHeight;
        final cellSize = cellWidth < cellHeight ? cellWidth : cellHeight;

        final canvasWidth = cellSize * room.gridWidth;
        final canvasHeight = cellSize * room.gridHeight;

        return Center(
          child: Container(
            width: canvasWidth,
            height: canvasHeight,
            decoration: BoxDecoration(
              color: _parseColor(room.floorColor),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _parseColor(room.backgroundColor),
                width: 4,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Stack(
              children: [
                // Grid overlay in edit mode
                if (isEditMode)
                  CustomPaint(
                    size: Size(canvasWidth, canvasHeight),
                    painter: _GridPainter(
                      gridWidth: room.gridWidth,
                      gridHeight: room.gridHeight,
                      cellSize: cellSize,
                    ),
                  ),

                // Placed furniture items
                ...room.placedItems.map((item) {
                  final furniture = FurnitureCatalog.getById(item.furnitureId);
                  if (furniture == null) return const SizedBox.shrink();

                  final isSelected = selectedItemId == item.instanceId;

                  return Positioned(
                    left: item.gridX * cellSize,
                    top: item.gridY * cellSize,
                    width: furniture.widthCells * cellSize,
                    height: furniture.heightCells * cellSize,
                    child: isEditMode
                        ? _DraggableFurniture(
                            item: item,
                            furniture: furniture,
                            cellSize: cellSize,
                            isSelected: isSelected,
                            onTap: () => onItemTap?.call(item.instanceId),
                            onDragEnd: (details, renderBox) {
                              final localPos =
                                  renderBox.globalToLocal(details.offset);
                              final newGridX = (localPos.dx / cellSize).floor();
                              final newGridY = (localPos.dy / cellSize).floor();
                              onItemMoved?.call(
                                  item.instanceId, newGridX, newGridY);
                            },
                          )
                        : _FurnitureWidget(
                            furniture: furniture,
                            cellSize: cellSize,
                          ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _GridPainter extends CustomPainter {
  final int gridWidth;
  final int gridHeight;
  final double cellSize;

  _GridPainter({
    required this.gridWidth,
    required this.gridHeight,
    required this.cellSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withOpacity(0.1)
      ..strokeWidth = 1;

    // Vertical lines
    for (int i = 0; i <= gridWidth; i++) {
      canvas.drawLine(
        Offset(i * cellSize, 0),
        Offset(i * cellSize, size.height),
        paint,
      );
    }

    // Horizontal lines
    for (int i = 0; i <= gridHeight; i++) {
      canvas.drawLine(
        Offset(0, i * cellSize),
        Offset(size.width, i * cellSize),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_GridPainter oldDelegate) => false;
}

class _FurnitureWidget extends StatelessWidget {
  final FurnitureItem furniture;
  final double cellSize;
  final bool isSelected;

  const _FurnitureWidget({
    required this.furniture,
    required this.cellSize,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(8),
        border: isSelected
            ? Border.all(color: Colors.blue, width: 3)
            : Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Text(
          furniture.emoji ?? '📦',
          style: TextStyle(fontSize: cellSize * 0.6),
        ),
      ),
    );
  }
}

class _DraggableFurniture extends StatelessWidget {
  final PlacedItem item;
  final FurnitureItem furniture;
  final double cellSize;
  final bool isSelected;
  final VoidCallback onTap;
  final Function(DraggableDetails details, RenderBox renderBox) onDragEnd;

  const _DraggableFurniture({
    required this.item,
    required this.furniture,
    required this.cellSize,
    required this.isSelected,
    required this.onTap,
    required this.onDragEnd,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Draggable<PlacedItem>(
        data: item,
        feedback: Material(
          color: Colors.transparent,
          child: Opacity(
            opacity: 0.8,
            child: SizedBox(
              width: furniture.widthCells * cellSize,
              height: furniture.heightCells * cellSize,
              child: _FurnitureWidget(
                furniture: furniture,
                cellSize: cellSize,
                isSelected: true,
              ),
            ),
          ),
        ),
        childWhenDragging: Opacity(
          opacity: 0.3,
          child: _FurnitureWidget(
            furniture: furniture,
            cellSize: cellSize,
          ),
        ),
        onDragEnd: (details) {
          final renderBox = context.findAncestorRenderObjectOfType<RenderBox>();
          if (renderBox != null) {
            onDragEnd(details, renderBox);
          }
        },
        child: _FurnitureWidget(
          furniture: furniture,
          cellSize: cellSize,
          isSelected: isSelected,
        ),
      ),
    );
  }
}
