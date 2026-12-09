import 'package:flutter/material.dart';
import '../app_state.dart';
import '../models.dart';

class InspectorPanel extends StatelessWidget {
  final AppState appState;
  const InspectorPanel({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final it = appState.selectedItem;
    if (it == null) {
      return Container(
        color: Colors.white,
        child: const Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'اضغط على أي عنصر في اللوحة لتعديل خصائصه.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
        ),
      );
    }
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(it.type,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 12)),
                  IconButton(
                    onPressed: () => appState.deleteItem(it.id),
                    icon: const Icon(Icons.delete, color: Colors.red, size: 18),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              initialValue: it.text,
              onFieldSubmitted: (v) => appState.updateItem(it.copyWith(text: v)),
              maxLines: 2,
              decoration: const InputDecoration(
                  labelText: 'النص', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _num(it.x, 'X', (v) => it.copyWith(x: v))),
                const SizedBox(width: 8),
                Expanded(child: _num(it.y, 'Y', (v) => it.copyWith(y: v))),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _num(it.w, 'W', (v) => it.copyWith(w: v))),
                const SizedBox(width: 8),
                Expanded(child: _num(it.h, 'H', (v) => it.copyWith(h: v))),
              ],
            ),
            const SizedBox(height: 8),
            TextFormField(
              initialValue: it.note,
              onFieldSubmitted: (v) => appState.updateItem(it.copyWith(note: v)),
              maxLines: 2,
              decoration: const InputDecoration(
                  labelText: 'ملاحظة برمجية', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String?>(
              value: it.linkTo,
              decoration: const InputDecoration(
                  labelText: 'الربط', border: OutlineInputBorder()),
              items: [
                const DropdownMenuItem<String?>(value: null, child: Text('بدون')),
                ...appState.project.screens.map(
                  (s) => DropdownMenuItem<String?>(
                      value: s.id, child: Text(s.name)),
                ),
              ],
              onChanged: (v) => appState.updateItem(it.copyWith(linkTo: v)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _num(double val, String label, WFItem Function(double) f) {
    return TextFormField(
      initialValue: val.toInt().toString(),
      keyboardType: TextInputType.number,
      onFieldSubmitted: (v) {
        final n = double.tryParse(v);
        if (n != null) appState.updateItem(f(n));
      },
      decoration: InputDecoration(
          labelText: label, border: const OutlineInputBorder(), isDense: true),
    );
  }
}