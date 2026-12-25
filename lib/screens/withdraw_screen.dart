import 'package:flutter/material.dart';

import '../data/wallet.dart';
import '../theme/app_theme.dart';
import '../widgets/widgets.dart';

/// Pops with the withdrawn amount in cents after a successful simulation.
class WithdrawScreen extends StatefulWidget {
  const WithdrawScreen({super.key, required this.availableCents});

  final int availableCents;

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amount = TextEditingController();
  bool _loading = false;
  bool _simulateFailure = false;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final cents = parseCents(_amount.text)!;
    FocusScope.of(context).unfocus();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm simulated withdrawal'),
        content: Text('Withdraw ${formatEuro(cents)} of cashback?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Withdraw'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _loading = true);

    // Stands in for a network call. No money moves.
    await Future<void>.delayed(const Duration(seconds: 1));
    if (!mounted) return;

    if (_simulateFailure) {
      setState(() => _loading = false);
      showMessage(context, 'Withdrawal failed. Your balance is unchanged.');
    } else {
      Navigator.pop(context, cents);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Block back navigation while the request is in progress.
    return PopScope(
      canPop: !_loading,
      child: Scaffold(
        appBar: AppBar(title: const Text('Withdraw cashback')),
        body: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(spaceM),
              children: [
                Text(
                  'Available: ${formatEuro(widget.availableCents)}',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: spaceM),
                TextFormField(
                  controller: _amount,
                  enabled: !_loading,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Amount',
                    prefixText: '€ ',
                    border: OutlineInputBorder(),
                  ),
                  validator: (text) =>
                      validateAmount(text ?? '', widget.availableCents),
                  onFieldSubmitted: (_) => _submit(),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Demo: simulate a failure'),
                  value: _simulateFailure,
                  onChanged: _loading
                      ? null
                      : (v) => setState(() => _simulateFailure = v),
                ),
                const SizedBox(height: spaceM),
                FilledButton(
                  onPressed: _loading ? null : _submit,
                  child: _loading
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            semanticsLabel: 'Processing withdrawal',
                          ),
                        )
                      : const Text('Confirm withdrawal'),
                ),
                const SizedBox(height: spaceS),
                const Text('Simulation only. No real transaction is made.'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
