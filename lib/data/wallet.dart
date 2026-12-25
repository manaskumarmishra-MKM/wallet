/// Models, mock data and business rules. No UI code here.
library;

enum Currency { points, cashback }

class WalletTransaction {
  const WalletTransaction({
    required this.title,
    required this.date,
    required this.amount,
    required this.currency,
    this.pending = false,
  });

  final String title;
  final DateTime date;

  /// Points, or euro cents for cashback. Negative means money or points left.
  final int amount;
  final Currency currency;
  final bool pending;
}

/// Illustrative minimum, not a verified European Pay rule.
const minWithdrawalCents = 500;

class Wallet {
  Wallet({
    required this.points,
    required this.cashbackCents,
    required this.transactions,
  });

  factory Wallet.mock() => Wallet(
        points: 1240,
        cashbackCents: 3750,
        transactions: [
          WalletTransaction(
            title: 'Café purchase',
            date: DateTime(2026, 12, 22),
            amount: 40,
            currency: Currency.points,
          ),
          WalletTransaction(
            title: 'Grocery cashback',
            date: DateTime(2026, 12, 20),
            amount: 215,
            currency: Currency.cashback,
          ),
          WalletTransaction(
            title: 'Reward redeemed',
            date: DateTime(2026, 12, 15),
            amount: -300,
            currency: Currency.points,
          ),
          WalletTransaction(
            title: 'Bookshop cashback',
            date: DateTime(2026, 12, 12),
            amount: 120,
            currency: Currency.cashback,
            pending: true,
          ),
        ],
      );

  final int points;

  /// Withdrawable cashback. Pending cashback is not included.
  int cashbackCents;

  /// Newest first.
  final List<WalletTransaction> transactions;

  bool get canWithdraw => cashbackCents >= minWithdrawalCents;

  void withdraw(int cents, DateTime date) {
    if (validateAmount(centsToText(cents), cashbackCents) != null) {
      throw ArgumentError.value(cents, 'cents', 'Not withdrawable');
    }
    cashbackCents -= cents;
    transactions.insert(
      0,
      WalletTransaction(
        title: 'Withdrawal (simulated)',
        date: date,
        amount: -cents,
        currency: Currency.cashback,
      ),
    );
  }
}

/// Accepts "12", "12.5" or "12,50". Returns null for anything else.
int? parseCents(String text) {
  final match =
      RegExp(r'^(\d{1,7})(?:[.,](\d{1,2}))?$').firstMatch(text.trim());
  if (match == null) return null;
  final euros = int.parse(match.group(1)!);
  final cents = int.parse((match.group(2) ?? '').padRight(2, '0'));
  return euros * 100 + cents;
}

/// Returns an error message, or null when the amount is valid.
String? validateAmount(String text, int availableCents) {
  if (text.trim().isEmpty) return 'Enter an amount';
  final cents = parseCents(text);
  if (cents == null) return 'Enter a valid amount, for example 10.50';
  if (cents == 0) return 'Amount must be more than zero';
  if (cents > availableCents) return 'Amount is more than your balance';
  if (cents < minWithdrawalCents) {
    return 'Minimum withdrawal is ${formatEuro(minWithdrawalCents)}';
  }
  return null;
}

String centsToText(int cents) => (cents / 100).toStringAsFixed(2);

String formatEuro(int cents) => '€${centsToText(cents)}';

String formatAmount(WalletTransaction t) {
  final sign = t.amount < 0 ? '−' : '+';
  final value = t.amount.abs();
  return t.currency == Currency.points
      ? '$sign$value pts'
      : '$sign${formatEuro(value)}';
}
