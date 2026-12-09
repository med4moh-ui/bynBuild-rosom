import 'package:flutter/material.dart';
import 'models.dart';
import 'catalog.dart';

class AppState extends ChangeNotifier {
  WFProject project;
  String? selectedItemId;
  String activeCategory = 'all';
  String searchQuery = '';
  bool showGrid = true;
  bool showInspector = true;
  bool explainMode = false;
  double zoom = 1.0;
  List<String> history = [];
  List<String> redo = [];

  AppState(this.project);

  WFScreen get activeScreen =>
      project.screens.firstWhere((s) => s.id == project.activeScreenId,
          orElse: () => project.screens.first);

  WFItem? get selectedItem {
    if (selectedItemId == null) return null;
    try {
      return activeScreen.items.firstWhere((i) => i.id == selectedItemId);
    } catch (_) {
      return null;
    }
  }

  void setActiveScreen(String id) {
    project.activeScreenId = id;
    selectedItemId = null;
    notifyListeners();
  }

  void addScreen() {
    final n = project.screens.length + 1;
    final id = 'scr_${DateTime.now().microsecondsSinceEpoch}';
    project.screens.add(WFScreen(id: id, name: 'شاشة $n', items: [
      WFItem(
        id: 'el_${DateTime.now().microsecondsSinceEpoch}',
        type: 'topbar', x: 8, y: 20, w: 344, h: 48,
        text: 'شاشة $n',
        bg: const Color(0xFFF3F4F6),
        border: const Color(0xFFD1D5DB),
        textColor: const Color(0xFF111827),
        radius: 0,
      ),
    ]));
    project.activeScreenId = id;
    selectedItemId = null;
    notifyListeners();
  }

  void deleteScreen(String id) {
    if (project.screens.length <= 1) return;
    project.screens.removeWhere((s) => s.id == id);
    if (project.activeScreenId == id) {
      project.activeScreenId = project.screens.first.id;
    }
    selectedItemId = null;
    notifyListeners();
  }

  void renameScreen(String id, String name) {
    project.screens.firstWhere((s) => s.id == id).name = name;
    notifyListeners();
  }

  void addComponent(CompDef def) {
    final dims = project.deviceSize.split('x');
    final devW = double.parse(dims[0]);
    final devH = double.parse(dims[1]);
    final w = def.w.clamp(0.0, devW - 20);
    final offset = (activeScreen.items.length % 6) * 14.0;
    final it = WFItem(
      id: 'el_${DateTime.now().microsecondsSinceEpoch}',
      type: def.type,
      x: (devW - w) / 2,
      y: (80 + offset).clamp(0.0, devH - def.h - 10),
      w: w,
      h: def.h,
      text: def.text,
      bg: def.bg,
      border: def.border,
      textColor: def.textColor,
      radius: def.radius,
      z: activeScreen.items.length + 1,
    );
    activeScreen.items.add(it);
    selectedItemId = it.id;
    notifyListeners();
  }

  void deleteItem(String id) {
    activeScreen.items.removeWhere((i) => i.id == id);
    selectedItemId = null;
    notifyListeners();
  }

  void updateItem(WFItem it) {
    final i = activeScreen.items.indexWhere((x) => x.id == it.id);
    if (i != -1) {
      activeScreen.items[i] = it;
      notifyListeners();
    }
  }

  void selectItem(String? id) {
    selectedItemId = id;
    notifyListeners();
  }

  void toggleGrid() {
    showGrid = !showGrid;
    notifyListeners();
  }

  void toggleInspector() {
    showInspector = !showInspector;
    notifyListeners();
  }

  void toggleExplain() {
    explainMode = !explainMode;
    notifyListeners();
  }

  void setZoom(double z) {
    zoom = z.clamp(0.6, 1.4);
    notifyListeners();
  }

  void setCategory(String c) {
    activeCategory = c;
    notifyListeners();
  }

  void setSearch(String q) {
    searchQuery = q;
    notifyListeners();
  }

  void setTitle(String t) {
    project.title = t;
    notifyListeners();
  }

  void setDeviceSize(String s) {
    project.deviceSize = s;
    notifyListeners();
  }
}