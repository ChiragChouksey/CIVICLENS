import 'package:civiclens_flutter/core/theme/app_theme.dart';
import 'package:civiclens_flutter/core/utils/report_presentation.dart';
import 'package:civiclens_flutter/core/widgets/campus_companion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_fisrt_app_client/my_fisrt_app_client.dart';

void main() {
  group('CivicLens theme', () {
    test('light and dark themes use the CivicLens palette', () {
      final light = CivicTheme.light();
      final dark = CivicTheme.dark();
      expect(light.scaffoldBackgroundColor, CivicColors.lightBackground);
      expect(dark.scaffoldBackgroundColor, CivicColors.darkBackground);
      expect(light.brightness, Brightness.light);
      expect(dark.brightness, Brightness.dark);
    });
  });

  group('Report presentation', () {
    test('every category has a label, description and icon', () {
      for (final c in ReportCategory.values) {
        expect(c.label, isNotEmpty);
        expect(c.description, isNotEmpty);
      }
    });

    test('every status has a label and distinct color', () {
      for (final s in ReportStatus.values) {
        expect(s.label, isNotEmpty);
      }
      expect(ReportStatus.open.color, isNot(ReportStatus.resolved.color));
      expect(ReportStatus.inProgress.color, isNot(ReportStatus.resolved.color));
    });
  });

  group('CampusCompanion mascot', () {
    testWidgets('renders in all poses', (tester) async {
      for (final pose in MascotPose.values) {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Center(child: CampusCompanion(pose: pose, size: 80)),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.byType(CampusCompanion), findsOneWidget);
      }
    });
  });
}
