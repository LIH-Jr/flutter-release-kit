import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:release_kit/release/release_info.dart';
import 'package:release_kit/release/release_screen.dart';

void main() {
  testWidgets('shows env, version and patch', (tester) async {
    Future<ReleaseInfo> fake() async => const ReleaseInfo(
      env: 'staging',
      version: '1.2.0',
      build: '42',
      patch: 3,
    );

    await tester.pumpWidget(MaterialApp(home: ReleaseScreen(loader: fake)));
    await tester.pumpAndSettle();

    expect(find.text('STAGING'), findsOneWidget);
    expect(find.text('1.2.0 (42) · patch 3'), findsOneWidget);
  });

  test('label hides patch when none is installed', () {
    const info = ReleaseInfo(env: 'prod', version: '1.0.0', build: '7');
    expect(info.label, '1.0.0 (7)');
  });
}
