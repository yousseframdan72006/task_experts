import 'package:flutter_test/flutter_test.dart';

import 'package:lumi_orders/lumi_orders_app.dart';
import 'package:lumi_orders/core/routing/app_router.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(LumiOrdersApp(appRouter: AppRouter()));

    // Wait for the route to build
    await tester.pumpAndSettle();

    expect(find.text('Home Page'), findsOneWidget);
  });
}
