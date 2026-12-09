import 'package:flutter/material.dart';
import '../app_state.dart';
import '../models.dart';

class CanvasStage extends StatefulWidget {
  final AppState appState;
  const CanvasStage({super.key, required this.appState});

  @override
  State<CanvasStage> createState() => _CanvasStageState();
}

class _CanvasStageState extends State<CanvasStage> {
  String? _dragId;
  Offset _dragStart = Offset.zero;
  Offset _origPos = Offset.zero;
  bool _resizing = false;
  Size _origSize = const Size(0, 0);

  @override
  Widget build(BuildContext context) {
    final dims = widget.appState.project.deviceSize.split('x');
    final devW = double.parse(dims[0]);
    final devH = double.parse(dims[1]);

    return Container(
      color: const Color(0xFFE5E7EB),
      child: Center(
        child: FittedBox(
          fit: BoxFit.contain,
          child: Transform.scale(
            scale: widget.appState.zoom,
            child: Container(
              width: devW,
              height: devH,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFF1F2937), width: 8),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Stack(
                children: [
                  if (widget.appState.showGrid)
                    Positioned.fill(child: CustomPaint(painter: _GridPainter())),
                  ...widget.appState.activeScreen.items.map(_buildItem),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildItem(WFItem item) {
    final isSel = item.id == widget.appState.selectedItemId;
    return Positioned(
      left: item.x,
      top: item.y,
      width: item.w,
      height: item.h,
      child: GestureDetector(
        onTap: () => widget.appState.selectItem(item.id),
        onPanStart: (d) {
          widget.appState.selectItem(item.id);
          _dragId = item.id;
          _dragStart = d.globalPosition;
          _origPos = Offset(item.x, item.y);
          _resizing = false;
        },
        onPanUpdate: (d) {
          if (_dragId != item.id || item.locked) return;
          final delta = d.globalPosition - _dragStart;
          final nx = (_origPos.dx + delta.dx / widget.appState.zoom)
              .clamp(0.0, double.infinity);
          final ny = (_origPos.dy + delta.dy / widget.appState.zoom)
              .clamp(0.0, double.infinity);
          widget.appState.updateItem(item.copyWith(x: nx, y: ny));
        },
        onPanEnd: (_) => _dragId = null,
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                color: item.bg,
                border: Border.all(color: item.border, width: 1.5),
                borderRadius: BorderRadius.circular(item.radius),
              ),
              child: Center(
                child: Text(
                  item.text,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: item.textColor,
                    fontSize: 12,
                    fontWeight: item.type == 'button'
                        ? FontWeight.bold
                        : FontWeight.w500,
                  ),
                ),
              ),
            ),
            if (isSel)
              Positioned.fill(
                child: IgnorePointer(
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFF2563EB), width: 2),
                      borderRadius: BorderRadius.circular(item.radius),
                    ),
                  ),
                ),
              ),
            if (isSel)
              Positioned(
                left: -6,
                bottom: -6,
                child: GestureDetector(
                  onPanStart: (d) {
                    _resizing = true;
                    _dragStart = d.globalPosition;
                    _origSize = Size(item.w, item.h);
                  },
                  onPanUpdate: (d) {
                    if (!_resizing) return;
                    final delta = d.globalPosition - _dragStart;
                    final nw = (_origSize.width + delta.dx / widget.appState.zoom)
                        .clamp(24.0, double.infinity);
                    final nh = (_origSize.height + delta.dy / widget.appState.zoom)
                        .clamp(4.0, double.infinity);
                    widget.appState.updateItem(item.copyWith(w: nw, h: nh));
                  },
                  onPanEnd: (_) => _resizing = false,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: const Color(0xFF2563EB),
                      border: Border.all(color: Colors.white, width: 2),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            if (item.note.isNotEmpty)
              Positioned(
                left: 2,
                top: 2,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: const BoxDecoration(
                      color: Color(0xFFD97706), shape: BoxShape.circle),
                  child: const Center(
                    child: Text('!',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            if (item.linkTo != null)
              Positioned(
                left: 2,
                bottom: 2,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                  decoration: BoxDecoration(
                      color: const Color(0xFF2563EB),
                      borderRadius: BorderRadius.circular(4)),
                  child: Text('➔ ${_name(item.linkTo!)}',
                      style:
                          const TextStyle(color: Colors.white, fontSize: 9)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _name(String id) {
    try {
      return widget.appState.project.screens.firstWhere((s) => s.id == id).name;
    } catch (_) {
      return id;
    }
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = const Color(0x142563EB)
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 20) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), p);
    }
    for (double y = 0; y < size.height; y += 20) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}