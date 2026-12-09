import 'package:flutter/material.dart';
import '../app_state.dart';
import '../catalog.dart';

class ComponentLibrary extends StatelessWidget {
  final AppState appState;
  const ComponentLibrary({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final filtered = catalog.where((c) {
      final m = appState.activeCategory == 'all' || c.cat == appState.activeCategory;
      final s = appState.searchQuery.isEmpty ||
          c.name.contains(appState.searchQuery) ||
          c.type.contains(appState.searchQuery.toLowerCase());
      return m && s;
    }).toList();

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(left: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text('مكتبة العناصر',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: TextField(
              onChanged: appState.setSearch,
              decoration: const InputDecoration(
                isDense: true,
                hintText: 'ابحث...',
                prefixIcon: Icon(Icons.search, size: 18),
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              ),
            ),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: ['all', 'layout', 'input', 'media', 'flow'].map((c) {
                final names = {
                  'all': 'الكل',
                  'layout': 'الهيكلة',
                  'input': 'الإدخال',
                  'media': 'العرض',
                  'flow': 'التدفق'
                };
                return Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: ChoiceChip(
                    label: Text(names[c]!, style: const TextStyle(fontSize: 11)),
                    selected: appState.activeCategory == c,
                    onSelected: (_) => appState.setCategory(c),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: filtered.length,
              itemBuilder: (context, i) {
                final d = filtered[i];
                return InkWell(
                  onTap: () => appState.addComponent(d),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9FAFB),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(d.icon, style: const TextStyle(fontSize: 20)),
                        const SizedBox(height: 4),
                        Text(d.name,
                            style: const TextStyle(
                                fontSize: 11, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}