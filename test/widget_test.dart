import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'package:untitled/main.dart';

void main() {
  Future<void> openHome(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
  }

  testWidgets('Bottom menu hides on descent and returns on reversal', (
    tester,
  ) async {
    await openHome(tester);
    final homeTab = find.text('Home');
    final homeScroll = find.byKey(const ValueKey('home-scroll'));
    final startingPosition = tester.getCenter(homeTab);
    final feedBottom = tester.getBottomLeft(homeScroll).dy;
    final scroll = tester.widget<CustomScrollView>(homeScroll).controller!;
    final statusBar = find.byType(AnnotatedRegion<SystemUiOverlayStyle>);
    expect(
      tester
          .widget<AnnotatedRegion<SystemUiOverlayStyle>>(statusBar.first)
          .value
          .statusBarIconBrightness,
      Brightness.light,
    );
    expect(find.text('Scroll for more').hitTestable(), findsOneWidget);

    await tester.fling(homeScroll, const Offset(0, -315), 2100);
    await tester.pumpAndSettle();
    final forwardOffset = scroll.offset;
    expect(forwardOffset, greaterThan(550));
    expect(scroll.position.maxScrollExtent, greaterThan(2300));

    expect(
      find.byKey(const ValueKey('home-search')).hitTestable(),
      findsNothing,
    );
    expect(find.text('Scroll for more').hitTestable(), findsNothing);
    expect(homeTab.hitTestable(), findsNothing);
    expect(tester.getTopLeft(homeTab).dy, greaterThanOrEqualTo(feedBottom));
    expect(tester.getBottomLeft(homeScroll).dy, feedBottom);
    expect(
      tester
          .widget<AnnotatedRegion<SystemUiOverlayStyle>>(statusBar.first)
          .value
          .statusBarIconBrightness,
      Brightness.dark,
    );

    await tester.drag(homeScroll, const Offset(0, 120));
    await tester.pumpAndSettle();
    final returnOffset = scroll.offset;
    expect(returnOffset, inExclusiveRange(100, forwardOffset));
    expect(homeTab.hitTestable(), findsOneWidget);
    expect(tester.getCenter(homeTab), startingPosition);

    await tester.tap(find.text('Wallet'));
    await tester.pumpAndSettle();
    expect(find.text('Your wallet'), findsOneWidget);

    await tester.tap(homeTab);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('home-search')).hitTestable(),
      findsNothing,
    );
    expect(scroll.offset, returnOffset);

    await tester.tap(homeTab);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('home-search')).hitTestable(),
      findsOneWidget,
    );
    expect(find.text('Scroll for more').hitTestable(), findsNothing);
    expect(homeTab.hitTestable(), findsOneWidget);
  });

  testWidgets('Services and featured offers swipe independently', (
    tester,
  ) async {
    await openHome(tester);

    final firstColumn = tester.getCenter(find.text('Food')).dx;
    expect(find.text('Shops').hitTestable(), findsNothing);

    await tester.drag(
      find.byKey(const ValueKey('services-carousel')),
      const Offset(-300, 0),
    );
    await tester.pumpAndSettle();
    expect(find.text('Airport').hitTestable(), findsOneWidget);
    expect(tester.getCenter(find.text('Shops')).dx, closeTo(firstColumn, 0.1));

    await tester.drag(
      find.byKey(const ValueKey('promotion-carousel')),
      const Offset(-265, 0),
    );
    await tester.pumpAndSettle();
    expect(find.text('Explore rides').hitTestable(), findsOneWidget);
    expect(find.text('Book a ride').hitTestable(), findsOneWidget);
    expect(find.text('Airport').hitTestable(), findsOneWidget);
    expect(find.text('Home').hitTestable(), findsOneWidget);

    await tester.tap(find.text('Scroll for more'));
    await tester.pumpAndSettle();
    expect(find.text('Basil & Rice').hitTestable(), findsOneWidget);
    expect(tester.getTopLeft(find.text('Basil & Rice')).dy, lessThan(240));
    expect(find.text('Scroll for more').hitTestable(), findsNothing);
    expect(find.text('Home').hitTestable(), findsNothing);
  });

  testWidgets('Payment shortcut opens the offline wallet', (tester) async {
    await openHome(tester);

    await tester.tap(find.text('ABA Pay'));
    await tester.pumpAndSettle();

    expect(find.text('Your wallet'), findsOneWidget);
    expect(find.text('0 KHR'), findsOneWidget);
  });

  testWidgets('Search filters bundled listings and opens details', (
    tester,
  ) async {
    await openHome(tester);

    await tester.tap(find.byKey(const ValueKey('home-search')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'coffee');
    await tester.pumpAndSettle();

    final result = find.descendant(
      of: find.byType(ListTile),
      matching: find.text('Sunday Coffee'),
    );
    expect(result, findsOneWidget);
    expect(find.widgetWithText(ListTile, 'Basil & Rice'), findsNothing);
    await tester.tap(result);
    await tester.pumpAndSettle();
    expect(find.textContaining('4.9 stars'), findsOneWidget);
  });
}
