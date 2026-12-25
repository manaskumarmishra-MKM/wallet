import 'package:flutter/material.dart';

import '../data/wallet.dart';
import '../theme/app_theme.dart';
import '../widgets/widgets.dart';
import 'invite_screen.dart';
import 'membership_screen.dart';
import 'withdraw_screen.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key, required this.wallet});

  final Wallet wallet;

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  /// null shows all activity.
  Currency? _filter;

  Future<T?> _open<T>(Widget screen) => Navigator.push<T>(
        context,
        MaterialPageRoute(builder: (_) => screen),
      );

  Future<void> _withdraw() async {
    final cents = await _open<int>(
      WithdrawScreen(availableCents: widget.wallet.cashbackCents),
    );
    if (cents == null || !mounted) return;
    setState(() => widget.wallet.withdraw(cents, DateTime.now()));
    showMessage(context, '${formatEuro(cents)} withdrawn (simulated)');
  }

  @override
  Widget build(BuildContext context) {
    final wallet = widget.wallet;
    final visible = wallet.transactions
        .where((t) => _filter == null || t.currency == _filter)
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Loyalty Wallet')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(spaceM),
          children: [
            BalanceCard(wallet: wallet),
            const SizedBox(height: spaceM),
            FilledButton.icon(
              onPressed: wallet.canWithdraw ? _withdraw : null,
              icon: const Icon(Icons.account_balance),
              label: const Text('Withdraw cashback'),
            ),
            Padding(
              padding: const EdgeInsets.only(top: spaceS),
              child: Text(
                wallet.canWithdraw
                    ? 'Eligible. Minimum ${formatEuro(minWithdrawalCents)}. '
                        'Points cannot be withdrawn.'
                    : 'You need at least ${formatEuro(minWithdrawalCents)} '
                        'of cashback to withdraw.',
              ),
            ),
            const SizedBox(height: spaceM),
            Card(
              margin: EdgeInsets.zero,
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.workspace_premium),
                    title: const Text(currentTier),
                    subtitle: const Text('View benefits and progress'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _open<void>(
                      MembershipScreen(points: wallet.points),
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.group_add),
                    title: const Text('Invite Friends'),
                    subtitle: const Text('Share your referral code'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _open<void>(const InviteScreen()),
                  ),
                ],
              ),
            ),
            const SectionHeader('Recent activity'),
            Wrap(
              spacing: spaceS,
              children: [
                for (final (label, value) in const [
                  ('All', null),
                  ('Points', Currency.points),
                  ('Cashback', Currency.cashback),
                ])
                  ChoiceChip(
                    label: Text(label),
                    selected: _filter == value,
                    onSelected: (_) => setState(() => _filter = value),
                  ),
              ],
            ),
            if (visible.isEmpty)
              const Padding(
                padding: EdgeInsets.all(spaceL),
                child: Text('No activity yet', textAlign: TextAlign.center),
              ),
            for (final t in visible) TransactionTile(transaction: t),
            const SectionHeader('Demo app'),
            const Text('All balances and activity are mock data.'),
          ],
        ),
      ),
    );
  }
}
