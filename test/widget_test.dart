import 'package:app_with_riverpod/data/model/country_list_model.dart';
import 'package:app_with_riverpod/ui/widgets/country_list_view.dart';
import 'package:app_with_riverpod/ui/widgets/failed_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('country list renders country names', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CountryListView(
            countryList: [
              CountryListModel(
                name: Name(common: 'Canada', official: 'Canada'),
              ),
              CountryListModel(
                name: Name(common: 'Japan', official: 'Japan'),
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Canada'), findsOneWidget);
    expect(find.text('Japan'), findsOneWidget);
  });

  testWidgets('failed widget shows the error and retries', (
    WidgetTester tester,
  ) async {
    var retried = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FailedWidget(
            errorMessage: 'Something went wrong',
            tryAgain: () => retried = true,
          ),
        ),
      ),
    );

    expect(find.text('Something went wrong'), findsOneWidget);

    await tester.tap(find.text('Try Again'));
    expect(retried, isTrue);
  });
}
