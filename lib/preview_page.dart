import 'package:flutter/material.dart';
import 'app_state.dart';

class PreviewPage extends StatefulWidget {
  final AppState appState;
  const PreviewPage({super.key, required this.appState});

  @override
  State<PreviewPage> createState() => _PreviewPageState();
}

class _PreviewPageState extends State<PreviewPage> {
  late String current;
  final List<String> hist = [];

  @override
  void initState() {
    super.initState();
    current = widget.appState.project.activeScreenId;
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.appState.project;
    final dims = p.deviceSize.split('x');
    final devW = double.parse(dims[0]);
    final devH = double.parse(dims[1]);
    final scr = p.screens.firstWhere((s) => s.id == current,
        orElse: () => p.screens.first);

    return Scaffold(
      appBar: AppBar(
        title: Text('معاينة: ${scr.name}'),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (hist.isNotEmpty) {
              setState(() => current = hist.removeLast());
            } else {
              Navigator.of(context).pop();
            }
          },
        ),
      ),
      body: Center(
        child: FittedBox(
          fit: BoxFit.contain,
          child: Container(
            width: devW + 16,
            height: devH + 16,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFF1F2937), width: 8),
              borderRadius: BorderRadius.circular(28),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                children: [
                  Positioned.fill(child: Container(color: Colors.white)),
                  ...scr.items.map((it) {
                    return Positioned(
                      left: it.x,
                      top: it.y,
                      width: it.w,
                      height: it.h,
                      child: GestureDetector(
                        onTap: it.linkTo != null
                            ? () {
                                setState(() {
                                  hist.add(current);
                                  current = it.linkTo!;
                                });
                              }
                            : null,
                        child: Container(
                          decoration: BoxDecoration(
                            color: it.bg,
                            border: Border.all(color: it.border, width: 1.5),
                            borderRadius: BorderRadius.circular(it.radius),
                          ),
                          child: Center(
                            child: Text(
                              it.text,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: it.textColor,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}