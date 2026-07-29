import 'package:flutter_test/flutter_test.dart';
import 'package:project_boilerplates/app.dart';
import 'package:project_boilerplates/flavors.dart';

void main() {
  setUp(() {
    F.appFlavor = Flavor.staging;
  });

  testWidgets('Homepage displays flavor title', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const App());

    // Verify that the title is displayed.
    expect(find.text('Hello Boilerplate Staging'), findsOneWidget);
  });
}
