# Design notes

**Layout.** The first thing I want to know in a wallet is how much I have, so the balances are at the top. The withdraw button is right below them. Membership and invites are used less often, so they are simple rows. Recent activity comes last.

**Points and cashback.** They are labelled separately and never added together, because I don't know of a fixed rate between them.

**Colours.** Navy (#172B55) for balances and main actions, with red (#D8323F) only for membership progress. I took both from the assignment brief. I did not confirm them inside the app.

**Typography and spacing.** Large bold numbers for balances, small labels above them, and gaps of 8, 16 and 24.

**Navigation.** Every action opens one screen and Back returns to the wallet.

**Interaction.** Withdrawal checks the amount, asks for confirmation, shows loading, then reports success or failure.
