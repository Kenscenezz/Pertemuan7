import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pertemuan_7/main.dart';

void main() {
  tearDown(dotenv.clean);

  testWidgets('Displays API_SERVER_URL from dotenv', (
    WidgetTester tester,
  ) async {
    dotenv.loadFromString(
      envString: 'API_SERVER_URL="https://dummyjson.com/test"',
    );

    await tester.pumpWidget(const MyApp());

    expect(find.text('Clean Architecture'), findsOneWidget);
    expect(find.text('https://dummyjson.com/test'), findsOneWidget);
  });

  testWidgets('Displays fallback text when API_SERVER_URL is empty', (
    WidgetTester tester,
  ) async {
    dotenv.loadFromString(envString: 'API_SERVER_URL=');

    await tester.pumpWidget(const MyApp());

    expect(find.text('Belum diatur'), findsOneWidget);
  });
}
