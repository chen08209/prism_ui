import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prism_ui/prism_ui.dart';

import '../helpers/host_scaffold.dart';
import '../helpers/test_app.dart';

void main() {
  testWidgets('a dragged row keeps its handle', (tester) async {
    Widget rowAt(int index) => SortableItem(
      key: ValueKey(index),
      index: index,
      child: DecorationListItem(
        title: Text('row $index'),
        trailing: Text('trailing $index'),
      ),
    );
    await tester.pumpWidget(
      HostApp(
        home: HostScaffold(
          body: SortModeScope(
            sorting: true,
            child: PrismReorderableListView(
              itemCount: 3,
              onReorderItem: (_, _) {},
              proxyDecorator: (_, index, animation) =>
                  commonProxyDecorator(rowAt(index), index, animation),
              itemBuilder: (_, index) => rowAt(index),
            ),
          ),
        ),
      ),
    );

    final drag = await tester.startGesture(
      tester.getCenter(find.text('row 0')),
      kind: PointerDeviceKind.mouse,
    );
    await tester.pump();
    await drag.moveBy(const Offset(0, 20));
    await tester.pump();
    await drag.moveBy(const Offset(0, 20));
    await tester.pump(const Duration(milliseconds: 300));

    final lifted = find.ancestor(
      of: find.text('row 0'),
      matching: find.byType(ProxyDecoratorProvider),
    );
    expect(lifted, findsOneWidget);
    expect(
      find.descendant(of: lifted, matching: find.byType(SortHandle)),
      findsOneWidget,
    );

    await drag.up();
    await tester.pumpAndSettle();
  });
}
