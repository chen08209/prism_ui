import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prism_ui/prism_ui.dart';
import '../helpers/test_app.dart';

void main() {
  testWidgets('DisabledMask applies filter only when status is true', (
    tester,
  ) async {
    await tester.pumpWidget(
      const HostApp(home: DisabledMask(status: true, child: Text('disabled'))),
    );

    expect(find.byType(ColorFiltered), findsOneWidget);

    await tester.pumpWidget(
      const HostApp(home: DisabledMask(status: false, child: Text('enabled'))),
    );

    expect(find.byType(ColorFiltered), findsNothing);
  });
}
