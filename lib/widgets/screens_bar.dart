import 'package:flutter/material.dart';
import '../app_state.dart';

class ScreensBar extends StatelessWidget {
  final AppState appState;
  const ScreensBar({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      color: const Color(0xFFF9FAFB),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          Expanded(
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: appState.project.screens.map((scr) {
                final active = scr.id == appState.project.activeScreenId;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                  child: InkWell(
                    onTap: () => appState.setActiveScreen(scr.id),
                    onLongPress: () => _menu(context, scr.id, scr.name),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: active ? const Color(0xFF1F2937) : Colors.white,
                        border: Border.all(color: const Color(0xFFE5E7EB)),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '📱 ${scr.name}',
                        style: TextStyle(
                          color: active ? Colors.white : const Color(0xFF6B7280),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          IconButton(
            onPressed: appState.addScreen,
            icon: const Icon(Icons.add, color: Color(0xFF2563EB)),
          ),
        ],
      ),
    );
  }

  void _menu(BuildContext context, String id, String name) {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('إعادة تسمية'),
              onTap: () {
                Navigator.pop(context);
                _rename(context, id, name);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text('حذف', style: TextStyle(color: Colors.red)),
              onTap: () {
                Navigator.pop(context);
                appState.deleteScreen(id);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _rename(BuildContext context, String id, String old) {
    final c = TextEditingController(text: old);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('إعادة تسمية'),
        content: TextField(controller: c),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
          ElevatedButton(
            onPressed: () {
              if (c.text.trim().isNotEmpty) appState.renameScreen(id, c.text.trim());
              Navigator.pop(ctx);
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }
}