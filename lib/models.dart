import 'package:flutter/material.dart';

class WFItem {
  String id;
  String type;
  double x, y, w, h;
  String text;
  Color bg, border, textColor;
  double radius;
  String note;
  String? linkTo;
  int z;
  bool locked;

  WFItem({
    required this.id,
    required this.type,
    required this.x,
    required this.y,
    required this.w,
    required this.h,
    required this.text,
    required this.bg,
    required this.border,
    required this.textColor,
    required this.radius,
    this.note = '',
    this.linkTo,
    this.z = 0,
    this.locked = false,
  });

  WFItem copyWith({
    String? id,
    String? type,
    double? x,
    double? y,
    double? w,
    double? h,
    String? text,
    Color? bg,
    Color? border,
    Color? textColor,
    double? radius,
    String? note,
    String? linkTo,
    int? z,
    bool? locked,
  }) =>
      WFItem(
        id: id ?? this.id,
        type: type ?? this.type,
        x: x ?? this.x,
        y: y ?? this.y,
        w: w ?? this.w,
        h: h ?? this.h,
        text: text ?? this.text,
        bg: bg ?? this.bg,
        border: border ?? this.border,
        textColor: textColor ?? this.textColor,
        radius: radius ?? this.radius,
        note: note ?? this.note,
        linkTo: linkTo ?? this.linkTo,
        z: z ?? this.z,
        locked: locked ?? this.locked,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'x': x,
        'y': y,
        'w': w,
        'h': h,
        'text': text,
        'bg': bg.value,
        'border': border.value,
        'textColor': textColor.value,
        'radius': radius,
        'note': note,
        'linkTo': linkTo,
        'z': z,
        'locked': locked,
      };

  factory WFItem.fromJson(Map<String, dynamic> j) => WFItem(
        id: j['id'] as String,
        type: j['type'] as String,
        x: (j['x'] as num).toDouble(),
        y: (j['y'] as num).toDouble(),
        w: (j['w'] as num).toDouble(),
        h: (j['h'] as num).toDouble(),
        text: j['text'] as String? ?? '',
        bg: Color(j['bg'] as int? ?? 0xFFFFFFFF),
        border: Color(j['border'] as int? ?? 0xFF9CA3AF),
        textColor: Color(j['textColor'] as int? ?? 0xFF111827),
        radius: (j['radius'] as num?)?.toDouble() ?? 0,
        note: j['note'] as String? ?? '',
        linkTo: j['linkTo'] as String?,
        z: j['z'] as int? ?? 0,
        locked: j['locked'] as bool? ?? false,
      );
}

class WFScreen {
  String id;
  String name;
  List<WFItem> items;

  WFScreen({required this.id, required this.name, List<WFItem>? items})
      : items = items ?? [];

  Map<String, dynamic> toJson() =>
      {'id': id, 'name': name, 'items': items.map((e) => e.toJson()).toList()};

  factory WFScreen.fromJson(Map<String, dynamic> j) => WFScreen(
        id: j['id'] as String,
        name: j['name'] as String,
        items: (j['items'] as List)
            .map((e) => WFItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

class WFProject {
  String title;
  String deviceSize;
  String activeScreenId;
  List<WFScreen> screens;

  WFProject({
    required this.title,
    required this.deviceSize,
    required this.activeScreenId,
    required this.screens,
  });

  Map<String, dynamic> toJson() => {
        'title': title,
        'deviceSize': deviceSize,
        'activeScreenId': activeScreenId,
        'screens': screens.map((e) => e.toJson()).toList(),
      };

  factory WFProject.fromJson(Map<String, dynamic> j) => WFProject(
        title: j['title'] as String? ?? 'مشروع',
        deviceSize: j['deviceSize'] as String? ?? '360x680',
        activeScreenId: j['activeScreenId'] as String? ?? 'scr_1',
        screens: (j['screens'] as List)
            .map((e) => WFScreen.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}