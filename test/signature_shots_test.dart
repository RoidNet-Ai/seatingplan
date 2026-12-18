import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:seatingplan/app.dart';
import 'package:seatingplan/data/store.dart';

Future<void> _loadFonts() async {
  final en = FontLoader('Noto Sans')
    ..addFont(rootBundle.load('assets/fonts/noto/NotoSans-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/noto/NotoSans-Bold.ttf'));
  await en.load();
  final ar = FontLoader('Almarai')
    ..addFont(rootBundle.load('assets/fonts/almarai/Almarai-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/almarai/Almarai-Bold.ttf'));
  await ar.load();
  final icons = FontLoader('MaterialIcons')
    ..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
  await icons.load();
}

const _seed = [
  {
    "id": "e1",
    "student": "Ali Hassan",
    "row": 1,
    "seat": 2,
    "pair": "",
    "front": true,
    "added": "2026-12-15",
    "notes": "Needs the front row"
  },
  {
    "id": "e2",
    "student": "Mariam Yusuf",
    "row": 1,
    "seat": 1,
    "pair": "",
    "front": true,
    "added": "2026-12-15",
    "notes": ""
  },
  {
    "id": "e3",
    "student": "Omar Khalid",
    "row": 2,
    "seat": 1,
    "pair": "quiet",
    "front": false,
    "added": "2026-12-15",
    "notes": ""
  },
  {
    "id": "e4",
    "student": "Layla Nasser",
    "row": 2,
    "seat": 2,
    "pair": "quiet",
    "front": false,
    "added": "2026-12-15",
    "notes": ""
  },
  {
    "id": "e5",
    "student": "Yousef Amin",
    "row": 3,
    "seat": 1,
    "pair": "",
    "front": false,
    "added": "2026-12-15",
    "notes": ""
  },
  {
    "id": "e6",
    "student": "Sara Idris",
    "row": 3,
    "seat": 2,
    "pair": "",
    "front": false,
    "added": "2026-12-15",
    "notes": ""
  },
  {
    "id": "e7",
    "student": "Hana Saleh",
    "row": 2,
    "seat": 3,
    "pair": "",
    "front": false,
    "added": "2026-12-15",
    "notes": ""
  },
  {
    "id": "e8",
    "student": "Karim Adel",
    "row": 3,
    "seat": 3,
    "pair": "",
    "front": false,
    "added": "2026-12-15",
    "notes": ""
  }
];

void main() {
  testWidgets('home screen with the signature surface', (tester) async {
    debugDisableShadows = false;
    await _loadFonts();
    SharedPreferences.setMockInitialValues({'records': jsonEncode(_seed)});
    final controller = await AppController.load();
    tester.view.physicalSize = const Size(1170, 4800);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(RoidApp(controller: controller));
    await tester.pump(const Duration(milliseconds: 400));
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/signature.png'));
    await tester.tap(find.text('Export').last);
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('goldens/export.png'));
    debugDisableShadows = true;
  });
}
