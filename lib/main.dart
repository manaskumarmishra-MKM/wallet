import 'package:flutter/material.dart';

import 'data/wallet.dart';
import 'screens/wallet_screen.dart';
import 'theme/app_theme.dart';

void main() => runApp(WalletApp(wallet: Wallet.mock()));

class WalletApp extends StatelessWidget {
  const WalletApp({super.key, required this.wallet});

  final Wallet wallet;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Loyalty Wallet',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      home: WalletScreen(wallet: wallet),
    );
  }
}
