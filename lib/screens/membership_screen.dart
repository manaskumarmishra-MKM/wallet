import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/widgets.dart';

/// Illustrative tiers: these are not verified European Pay benefits.
const currentTier = 'Silver member';
const _goldThreshold = 2000;

const _tiers = {
  'Silver (current)': ['Points on purchases', 'Partner offers'],
  'Gold': ['Everything in Silver', 'Early access to offers'],
};

class MembershipScreen extends StatelessWidget {
  const MembershipScreen({super.key, required this.points});

  final int points;

  @override
  Widget build(BuildContext context) {
    final remaining = (_goldThreshold - points).clamp(0, _goldThreshold);

    return Scaffold(
      appBar: AppBar(title: const Text('Membership')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(spaceM),
          children: [
            Text(
              currentTier,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: spaceM),
            LinearProgressIndicator(
              value: (points / _goldThreshold).clamp(0.0, 1.0),
              minHeight: 8,
              semanticsLabel: 'Progress to Gold',
            ),
            const SizedBox(height: spaceS),
            Text('$remaining points to Gold'),
            const SectionHeader('Benefits (illustrative)'),
            for (final tier in _tiers.entries)
              ExpansionTile(
                title: Text(tier.key),
                children: [
                  for (final benefit in tier.value)
                    ListTile(
                      leading: const Icon(Icons.check),
                      title: Text(benefit),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
