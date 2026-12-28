import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:loyalty_wallet/data/wallet.dart';
import 'package:loyalty_wallet/main.dart';

void main() {
  test('rejects bad amounts and accepts good ones', () {
    for (final bad in ['', 'abc', '-5', '1.234', '0', '4.99', '37.51']) {
      expect(validateAmount(bad, 3750), isNotNull, reason: bad);
    }
    for (final good in ['5', '12,5', '37.50']) {
      expect(validateAmount(good, 3750), isNull, reason: good);
    }
  });

  test('withdraw updates balance and history', () {
    final wallet = Wallet.mock()..withdraw(1000, DateTime(2026, 12, 25));
    expect(wallet.cashbackCents, 2750);
    expect(wallet.points, 1240);
    expect(wallet.transactions.first.amount, -1000);
    expect(() => wallet.withdraw(9999, DateTime(2026)), throwsArgumentError);
  });

  testWidgets('shows empty and ineligible states', (tester) async {
    final empty = Wallet(points: 0, cashbackCents: 0, transactions: []);
    await tester.pumpWidget(WalletApp(wallet: empty));

    expect(find.textContaining('You need at least'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('No activity yet'), 200);
  });

  // A layout overflow makes a widget test fail.
  for (final size in const [Size(320, 568), Size(412, 915)]) {
    testWidgets('all screens work at $size', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final wallet = Wallet.mock();
      await tester.pumpWidget(WalletApp(wallet: wallet));

      Future<void> tap(String text) async {
        await tester.ensureVisible(find.text(text));
        await tester.pumpAndSettle();
        await tester.tap(find.text(text));
        await tester.pumpAndSettle();
      }

      await tap('Silver member');
      await tap('Gold');
      await tester.pageBack();
      await tester.pumpAndSettle();

      await tap('Invite Friends');
      await tap('Share (simulated)');
      expect(find.textContaining('Nothing was sent'), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();

      // On short screens the lazy list drops the button after scrolling down.
      await tester.drag(find.byType(ListView), const Offset(0, 1000));
      await tester.pumpAndSettle();

      await tap('Withdraw cashback');
      await tap('Confirm withdrawal');
      expect(find.text('Enter an amount'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField), '10');
      await tap('Confirm withdrawal');
      await tap('Cancel');
      expect(wallet.cashbackCents, 3750);
      await tap('Confirm withdrawal');
      await tester.tap(find.text('Withdraw'));
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(wallet.cashbackCents, 2750);
    });
  }

  testWidgets('main screen survives double-size text', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(WalletApp(wallet: Wallet.mock()));

    await tester.scrollUntilVisible(find.textContaining('mock data'), 200);
    expect(tester.takeException(), isNull);
  });
}
