// ignore_for_file: unused_element, unused_import
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:seatingplan/app.dart';
import 'package:seatingplan/core/theme.dart';
import 'package:seatingplan/data/store.dart';
import 'package:seatingplan/ui/settings_page.dart';
import 'package:seatingplan/ui/tools_page.dart';
import 'package:seatingplan/ui/record_editor.dart';

import 'package:seatingplan/ui/signature.dart';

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

Future<AppController> _boot({bool arabic = false}) async {
  SharedPreferences.setMockInitialValues({
    'records': jsonEncode(_seed),
    if (arabic) 'language': 'ar',
  });
  return AppController.load();
}

void _size(WidgetTester tester) {
  tester.view.physicalSize = const Size(1170, 4800);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> _shell(WidgetTester tester, AppController controller) async {
  await tester.pumpWidget(RoidApp(controller: controller));
  // Two pumps: the first frame starts any animated appearance (an error line,
  // a fade) and the second lands it. A single pump captures the frame where the
  // new thing is present in the tree but still transparent, which is how a
  // reserved-but-blank error line was mistaken for a defect.
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

/// A single page in the app's own theme and scope, so a capture does not depend
/// on tapping through an animated shell.
Future<void> _page(WidgetTester tester, AppController controller, Widget page) async {
  await tester.pumpWidget(
    AppScope(
      controller: controller,
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.build(
            controller.spec,
            Brightness.light,
            arabic: controller.arabic,
          ),
          locale: controller.arabic ? const Locale('ar') : const Locale('en'),
          supportedLocales: const [Locale('en'), Locale('ar')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          home: Scaffold(body: page),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

void main() {
  // Pin the clock: the frames show this week's strip and a relative counter,
  // so an unpinned clock re-cuts the golden every week.
  setUp(() => appNow = () => DateTime(2026, 12, 15, 9));
  tearDown(() => appNow = DateTime.now);

  setUpAll(() async {
    await _loadFonts();
  });

  testWidgets('home screen with the signature surface', (tester) async {
    debugDisableShadows = false;
    final controller = await _boot();
    _size(tester);
    await _shell(tester, controller);
    await tester.pump(const Duration(milliseconds: 200));
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/signature.png'),
    );
    await tester.tap(find.text('Export').last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/export.png'),
    );
    debugDisableShadows = true;
  });
}
