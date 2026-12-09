import 'package:flutter/material.dart';
import 'app_state.dart';
import 'models.dart';
import 'storage.dart';
import 'editor_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  AppState? _state;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final saved = await Storage.load();
    setState(() => _state = AppState(saved ?? _defaultProject()));
  }

  WFProject _defaultProject() => WFProject(
        title: 'تطبيقي الجديد',
        deviceSize: '360x680',
        activeScreenId: 'scr_1',
        screens: [
          WFScreen(id: 'scr_1', name: 'الشاشة الرئيسية', items: [
            WFItem(
              id: 'el_1', type: 'topbar', x: 8, y: 20, w: 344, h: 48,
              text: 'الرئيسية',
              bg: const Color(0xFFF3F4F6),
              border: const Color(0xFFD1D5DB),
              textColor: const Color(0xFF111827),
              radius: 0, note: 'شريط علوي ثابت',
            ),
            WFItem(
              id: 'el_2', type: 'search', x: 25, y: 82, w: 310, h: 42,
              text: '🔍 ابحث هنا...',
              bg: const Color(0xFFF9FAFB),
              border: const Color(0xFFD1D5DB),
              textColor: const Color(0xFF6B7280),
              radius: 20,
            ),
            WFItem(
              id: 'el_3', type: 'button', x: 50, y: 325, w: 260, h: 46,
              text: 'استكشف التفاصيل',
              bg: const Color(0xFF1F2937),
              border: const Color(0xFF1F2937),
              textColor: const Color(0xFFFFFFFF),
              radius: 10, linkTo: 'scr_2', note: 'ينتقل للتفاصيل',
            ),
          ]),
          WFScreen(id: 'scr_2', name: 'شاشة التفاصيل', items: [
            WFItem(
              id: 'el_21', type: 'topbar', x: 8, y: 20, w: 344, h: 48,
              text: '→ التفاصيل',
              bg: const Color(0xFFF3F4F6),
              border: const Color(0xFFD1D5DB),
              textColor: const Color(0xFF111827),
              radius: 0, linkTo: 'scr_1',
            ),
            WFItem(
              id: 'el_22', type: 'image', x: 25, y: 82, w: 310, h: 150,
              text: '🖼️ صورة العنصر',
              bg: const Color(0xFFE5E7EB),
              border: const Color(0xFF9CA3AF),
              textColor: const Color(0xFF374151),
              radius: 12,
            ),
          ]),
        ],
      );

  @override
  Widget build(BuildContext context) {
    if (_state == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: const Color(0xFF1F2937),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Center(
                  child: Text('م',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 48,
                          fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 24),
              const Text('مُخطِّط',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Wireframe Studio',
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => EditorPage(appState: _state!),
                  ));
                },
                icon: const Icon(Icons.design_services),
                label: const Text('ابدأ التصميم'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2563EB),
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  textStyle: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}