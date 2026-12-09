import 'package:flutter/material.dart';
import 'app_state.dart';
import 'storage.dart';
import 'widgets/screens_bar.dart';
import 'widgets/library.dart';
import 'widgets/canvas.dart';
import 'widgets/inspector.dart';
import 'preview_page.dart';
import 'export_page.dart';

class EditorPage extends StatefulWidget {
  final AppState appState;
  const EditorPage({super.key, required this.appState});

  @override
  State<EditorPage> createState() => _EditorPageState();
}

class _EditorPageState extends State<EditorPage> {
  late AppState s;

  @override
  void initState() {
    super.initState();
    s = widget.appState;
    s.addListener(_on);
  }

  void _on() => setState(() {});

  @override
  void dispose() {
    s.removeListener(_on);
    super.dispose();
  }

  Future<void> _save() async {
    await Storage.save(s.project);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('💾 تم الحفظ'), duration: Duration(seconds: 1)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.of(context).size.width < 900;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: const Color(0xFF1F2937),
                borderRadius: BorderRadius.circular(7),
              ),
              child: const Center(
                child: Text('م',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextFormField(
                initialValue: s.project.title,
                onFieldSubmitted: (v) => s.setTitle(v.isEmpty ? 'مشروع' : v),
                decoration: const InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                ),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: _save, icon: const Icon(Icons.save, color: Color(0xFF059669))),
          IconButton(
            onPressed: s.toggleGrid,
            icon: Icon(Icons.grid_on,
                color: s.showGrid ? const Color(0xFF2563EB) : Colors.grey),
          ),
          IconButton(
            onPressed: s.toggleInspector,
            icon: Icon(Icons.tune,
                color: s.showInspector ? const Color(0xFF2563EB) : Colors.grey),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => PreviewPage(appState: s)),
            ),
            icon: const Icon(Icons.play_arrow, color: Color(0xFF2563EB)),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => ExportPage(appState: s)),
            ),
            icon: const Icon(Icons.share),
          ),
        ],
      ),
      body: Column(
        children: [
          ScreensBar(appState: s),
          Expanded(
            child: mobile
                ? Column(
                    children: [
                      Expanded(child: CanvasStage(appState: s)),
                      if (s.showInspector)
                        SizedBox(
                            height: 220, child: InspectorPanel(appState: s)),
                      SizedBox(height: 160, child: ComponentLibrary(appState: s)),
                    ],
                  )
                : Row(
                    children: [
                      SizedBox(
                          width: 240, child: ComponentLibrary(appState: s)),
                      Expanded(child: CanvasStage(appState: s)),
                      if (s.showInspector)
                        SizedBox(
                            width: 280, child: InspectorPanel(appState: s)),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}