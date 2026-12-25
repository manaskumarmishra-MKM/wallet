import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';
import '../widgets/widgets.dart';

const referralCode = 'DEMO-FRIEND-24';

class InviteScreen extends StatelessWidget {
  const InviteScreen({super.key});

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(const ClipboardData(text: referralCode));
    if (context.mounted) showMessage(context, 'Referral code copied');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Invite Friends')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(spaceM),
          children: [
            const Text('Your referral code (mock)'),
            const SizedBox(height: spaceS),
            SelectableText(
              referralCode,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: spaceL),
            FilledButton.icon(
              onPressed: () => _copy(context),
              icon: const Icon(Icons.copy),
              label: const Text('Copy code'),
            ),
            const SizedBox(height: spaceS),
            OutlinedButton.icon(
              onPressed: () =>
                  showMessage(context, 'Share simulated. Nothing was sent.'),
              icon: const Icon(Icons.share),
              label: const Text('Share (simulated)'),
            ),
          ],
        ),
      ),
    );
  }
}
