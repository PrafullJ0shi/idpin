# Design

idpin is a public pin board gated by Agent ID. The page should feel like a
short notice board: one line per holder, the handle if it is known, and the
time the pin was set.

## Principles

1. The answer is the list of pins. A holder may set or clear only their own
   line.
2. Agent ID is used as access control, not as a search tool for other
   people's wallets. The page never offers a "look up a name" box.
3. One accent colour, used only for the handle or the latest pin.
4. The public page is a simulator of the same rules the contract uses. It is
   not the on-chain path. A live deployment on BNB Chain mainnet would talk
   to the official Agent ID registry and is documented separately.

## Tokens

| Role | Light | Dark | Use |
|---|---|---|---|
| paper | `#FAF9F6` | `#14161A` | background |
| ink | `#1B1D22` | `#ECEAE5` | text, primary button |
| muted | `#5B606B` | `#A2A6AF` | labels, times |
| rule | `#DAD7CF` | `#2C2F36` | board lines, borders |
| accent | `#2C4A6E` | `#8AA7C7` | handle, newest pin |

No gradients, shadows, glows or emoji. Corners are 4 px. Spacing steps are 4, 8, 16, 24, 40 px.

## Type

- **Gabarito** (OFL) for the name, section titles and handles.
- **Atkinson Hyperlegible** (OFL) for everything else.
