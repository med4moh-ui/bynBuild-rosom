import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'models.dart';

class Exporter {
  static Future<void> shareJson(WFProject p) async {
    final s = const JsonEncoder.withIndent('  ').convert(p.toJson());
    final dir = await getTemporaryDirectory();
    final f = File('${dir.path}/project.json');
    await f.writeAsString(s);
    await Share.shareXFiles([XFile(f.path)], text: p.title);
  }

  static String tree(WFProject p) {
    final b = StringBuffer();
    b.writeln('📦 ${p.title} (${p.deviceSize})');
    b.writeln('═' * 40);
    for (var i = 0; i < p.screens.length; i++) {
      final s = p.screens[i];
      final last = i == p.screens.length - 1;
      b.writeln('${last ? "└──" : "├──"} 📱 ${i + 1}. ${s.name}');
      for (var j = 0; j < s.items.length; j++) {
        final it = s.items[j];
        final lastIt = j == s.items.length - 1;
        b.writeln('${last ? "    " : "│   "}${lastIt ? "└──" : "├──"} ${it.type}: "${it.text.replaceAll("\n", " ")}" (${it.w.toInt()}×${it.h.toInt()})');
      }
    }
    return b.toString();
  }

  static String markdown(WFProject p) {
    final b = StringBuffer();
    b.writeln('# ${p.title}\n');
    b.writeln('- المقاس: ${p.deviceSize}');
    b.writeln('- الشاشات: ${p.screens.length}\n');
    for (var i = 0; i < p.screens.length; i++) {
      final s = p.screens[i];
      b.writeln('## ${i + 1}. ${s.name}\n');
      b.writeln('| # | النوع | النص | X,Y | W×H |');
      b.writeln('|---|---|---|---|---|');
      for (var j = 0; j < s.items.length; j++) {
        final it = s.items[j];
        b.writeln('| ${j + 1} | ${it.type} | ${it.text.replaceAll("\n", " ")} | ${it.x.toInt()},${it.y.toInt()} | ${it.w.toInt()}×${it.h.toInt()} |');
      }
      b.writeln();
    }
    return b.toString();
  }

  static String prompt(WFProject p) {
    final b = StringBuffer();
    b.writeln('ابنِ تطبيق هاتف تفاعلي بالعربية (RTL) باسم "${p.title}" بمقاس (${p.deviceSize}px):\n');
    for (var i = 0; i < p.screens.length; i++) {
      final s = p.screens[i];
      b.writeln('### الشاشة ${i + 1}: ${s.name}');
      for (var j = 0; j < s.items.length; j++) {
        final it = s.items[j];
        b.writeln('${j + 1}. ${it.type}: "${it.text.replaceAll("\n", " / ")}" | (${it.x.toInt()},${it.y.toInt()}) ${it.w.toInt()}×${it.h.toInt()}');
      }
      b.writeln();
    }
    return b.toString();
  }

  static String html(WFProject p) {
    final dims = p.deviceSize.split('x');
    final screens = jsonEncode(p.screens.map((e) => e.toJson()).toList());
    return '''<!DOCTYPE html>
<html lang="ar" dir="rtl"><head>
<meta charset="UTF-8"/><meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>${p.title}</title>
<style>*{box-sizing:border-box}body{margin:0;font-family:system-ui,Tahoma,sans-serif;background:#e5e7eb;display:flex;align-items:center;justify-content:center;min-height:100dvh;padding:16px}.phone{width:${dims[0]}px;height:${dims[1]}px;background:#fff;border:8px solid #1f2937;border-radius:28px;overflow:hidden;position:relative}.el{position:absolute;display:flex;align-items:center;justify-content:center;text-align:center;white-space:pre-line;padding:4px 8px;font-size:12px;font-weight:500}.el[data-link]{cursor:pointer}</style>
</head><body><div class="phone" id="phone"></div>
<script>
const S=$screens;let C=S[0].id;const H=document.getElementById('phone');
function R(id){const s=S.find(x=>x.id===id);H.innerHTML='';s.items.sort((a,b)=>(a.z||0)-(b.z||0)).forEach(i=>{const e=document.createElement('div');e.className='el';e.style.cssText=`left:\${i.x}px;top:\${i.y}px;width:\${i.w}px;height:\${i.h}px;background:\${i.bg};border:1.5px solid \${i.border};border-radius:\${i.radius}px;color:\${i.textColor};z-index:\${(i.z||0)+2}`;e.textContent=i.text;if(i.linkTo&&S.some(x=>x.id===i.linkTo)){e.setAttribute('data-link','1');e.onclick=()=>{C=i.linkTo;R(C)}}H.appendChild(e)})}
R(C);
</script></body></html>''';
  }

  static Future<void> sharePng(GlobalKey key, String name) async {
    final b = key.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (b == null) return;
    final img = await b.toImage(pixelRatio: 2);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    if (data == null) return;
    final dir = await getTemporaryDirectory();
    final f = File('${dir.path}/$name.png');
    await f.writeAsBytes(data.buffer.asUint8List());
    await Share.shareXFiles([XFile(f.path)], text: name);
  }
}