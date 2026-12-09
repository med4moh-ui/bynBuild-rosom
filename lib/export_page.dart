import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_state.dart';
import 'export.dart';

class ExportPage extends StatelessWidget {
  final AppState appState;
  const ExportPage({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('التصدير'), backgroundColor: Colors.white, elevation: 0),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _tile(context, 'شجرة هيكلية', 'نص ASCII', Icons.account_tree,
              () => _show(context, 'شجرة', Exporter.tree(appState.project))),
          _tile(context, 'تقرير Markdown', 'مواصفات المبرمج', Icons.description,
              () => _show(context, 'تقرير', Exporter.markdown(appState.project))),
          _tile(context, 'برومبت AI', 'جاهز للذكاء الاصطناعي', Icons.smart_toy,
              () => _show(context, 'برومبت', Exporter.prompt(appState.project))),
          _tile(context, 'HTML تفاعلي', 'نموذج قابل للنقر', Icons.language,
              () => _show(context, 'HTML', Exporter.html(appState.project))),
          _tile(context, 'مشروع JSON', 'مشاركة المشروع', Icons.data_object,
              () => Exporter.shareJson(appState.project)),
        ],
      ),
    );
  }

  Widget _tile(BuildContext context, String t, String sub, IconData ic, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(ic, color: const Color(0xFF2563EB)),
        title: Text(t, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(sub),
        onTap: onTap,
      ),
    );
  }

  void _show(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: SizedBox(
          width: double.maxFinite,
          height: 400,
          child: SingleChildScrollView(
            child: SelectableText(content,
                style: const TextStyle(fontFamily: 'monospace', fontSize: 12)),
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('إغلاق')),
          ElevatedButton.icon(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: content));
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم النسخ'), duration: Duration(seconds: 1)),
              );
            },
            icon: const Icon(Icons.copy),
            label: const Text('نسخ'),
          ),
        ],
      ),
    );
  }
}