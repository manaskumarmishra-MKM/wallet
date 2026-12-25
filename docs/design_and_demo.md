# Design specification (Figma-ready; no Figma file has been created)

Frame: 360 × 800. Spacing: 8, 16, 24. Font: Material default (Roboto), not a verified brand font.

## Tokens
- Brand seed: #1F3A93 (placeholder). Other colours come from the Material 3 scheme.
- Type: balance 28 bold; screen and section title 22; body 14–16.
- Card radius 12. Button height 52, fully rounded.

## Main screen, top to bottom
1. App bar: "Loyalty Wallet"
2. Balance card: points and cashback, separate labels
3. Primary button "Withdraw cashback" with eligibility line
4. Rows: membership, Invite Friends
5. Activity: All / Points / Cashback filter, transaction rows (icon, title, status and date, amount)

## Component states
- Button: enabled, disabled, loading
- Input: empty, focused, error
- List: populated, empty
- Feedback: snackbar

## Prototype links
- Withdraw button → Withdraw screen → loading → Main with snackbar (failure stays on screen)
- Membership row → Membership → expand tier → back
- Invite row → Invite → copy or share snackbar → back

## Rationale
Balances come first because they answer the main question. Points and euros are labelled apart so they are never read as the same money. One primary action keeps the hierarchy clear. Membership and referral are quieter rows. Navigation is one level deep.

# Demo script (about 90 seconds)
1. Show the two balances and explain why there is no conversion.
2. Filter activity.
3. Withdraw: submit empty, then an excessive amount, then a simulated failure, then succeed.
4. Show the updated balance and new row.
5. Open membership, then Invite Friends and copy the code.
6. Say what is mock and what still needs verification.

# Interview notes
- `setState` is enough: one screen owns the wallet; the withdraw screen only returns an amount.
- Money is stored as integer cents to avoid floating-point errors.
- Validation is a plain function, so it is tested without UI.
