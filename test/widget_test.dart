import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mandobly/core/models/account_models.dart';
import 'package:mandobly/core/models/listing.dart';
import 'package:mandobly/core/widgets/widgets.dart';
import 'package:mandobly/theme/forest_theme.dart';

/// Wraps a widget in the app theme so tokens resolve during tests.
Widget _host(Widget child) => MaterialApp(
      theme: ForestTheme.light,
      home: Scaffold(body: Center(child: child)),
    );

void main() {
  group('ForestButton', () {
    testWidgets('renders its label and fires onPressed', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        _host(ForestButton(label: 'Continue', onPressed: () => taps++)),
      );

      expect(find.text('Continue'), findsOneWidget);
      await tester.tap(find.text('Continue'));
      expect(taps, 1);
    });

    testWidgets('does not fire while loading', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        _host(ForestButton(
          label: 'Saving',
          loading: true,
          onPressed: () => taps++,
        )),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.tap(find.byType(ForestButton));
      expect(taps, 0);
    });
  });

  group('OTPInputRow', () {
    testWidgets('reports the code once every box is filled', (tester) async {
      String? completed;
      await tester.pumpWidget(
        _host(OTPInputRow(length: 4, onCompleted: (c) => completed = c)),
      );

      final fields = find.byType(TextField);
      expect(fields, findsNWidgets(4));

      for (var i = 0; i < 4; i++) {
        await tester.enterText(fields.at(i), '${i + 1}');
        await tester.pump();
      }

      expect(completed, '1234');
    });
  });

  group('StatusPill', () {
    testWidgets('labels each lifecycle state', (tester) async {
      for (final (status, label) in const [
        (OrderStatus.pending, 'Pending'),
        (OrderStatus.completed, 'Completed'),
        (OrderStatus.cancelled, 'Cancelled'),
      ]) {
        await tester.pumpWidget(_host(StatusPill(status: status)));
        expect(find.text(label), findsOneWidget);
      }
    });
  });

  group('ListingCard', () {
    const listing = Listing(
      id: 'l_test',
      title: 'Emerald Shores Villa',
      category: 'Estate',
      price: r'$3.4M',
      imageUrl: 'assets/images/marketplace_home_01.png',
      kind: ListingKind.estate,
      specs: {'beds': '4'},
    );

    testWidgets('shows title, uppercase category and price', (tester) async {
      await tester.pumpWidget(
        _host(const SizedBox(width: 200, child: ListingCard(listing: listing))),
      );

      expect(find.text('Emerald Shores Villa'), findsOneWidget);
      expect(find.text('ESTATE'), findsOneWidget);
      expect(find.text(r'$3.4M'), findsOneWidget);
    });

    testWidgets('toggling save invokes the callback', (tester) async {
      var toggled = 0;
      await tester.pumpWidget(
        _host(SizedBox(
          width: 200,
          child: ListingCard(
            listing: listing,
            onSaveToggled: () => toggled++,
          ),
        )),
      );

      await tester.tap(find.byType(FavouriteButton));
      expect(toggled, 1);
    });
  });

  group('EmptyState', () {
    testWidgets('renders the recovery action when provided', (tester) async {
      var retried = 0;
      await tester.pumpWidget(
        _host(EmptyState.error(onAction: () => retried++)),
      );

      expect(find.text('Something went wrong'), findsOneWidget);
      await tester.tap(find.text('Try again'));
      expect(retried, 1);
    });
  });
}
