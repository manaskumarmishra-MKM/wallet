import 'package:flutter/material.dart';

import '../data/wallet.dart';
import '../theme/app_theme.dart';

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key, required this.wallet});

  final Wallet wallet;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onColor = theme.colorScheme.onPrimary;

    Widget balance(String label, String value) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(color: onColor)),
            Text(
              value,
              style: theme.textTheme.headlineMedium?.copyWith(
                color: onColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        );

    return Card(
      margin: EdgeInsets.zero,
      color: theme.colorScheme.primary,
      child: Padding(
        padding: const EdgeInsets.all(spaceL),
        // Wrap moves the second balance to a new line on narrow screens.
        child: SizedBox(
          width: double.infinity,
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: spaceL,
            runSpacing: spaceM,
            children: [
              balance('Loyalty points', '${wallet.points} pts'),
              balance('Cashback available', formatEuro(wallet.cashbackCents)),
            ],
          ),
        ),
      ),
    );
  }
}

class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.transaction});

  final WalletTransaction transaction;

  @override
  Widget build(BuildContext context) {
    final t = transaction;
    final date = MaterialLocalizations.of(context).formatMediumDate(t.date);
    final status = t.pending
        ? 'Pending'
        : t.amount < 0
            ? (t.currency == Currency.points ? 'Redeemed' : 'Withdrawn')
            : 'Earned';

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        child: Icon(t.amount < 0 ? Icons.north_east : Icons.south_west),
      ),
      // Wrap lets the amount drop to a new line when text is large.
      title: Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: spaceS,
        children: [
          Text(t.title),
          Text(
            formatAmount(t),
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
      subtitle: Text('$status · $date'),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: spaceL, bottom: spaceS),
      child: Text(text, style: Theme.of(context).textTheme.titleLarge),
    );
  }
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
