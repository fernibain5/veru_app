# Veru — project context for Claude Code

Veru is a free Flutter app (Android + iOS) for Mexican sellers. It verifies that an
**interbank SPEI transfer** really arrived in the seller's account by checking
Banxico's public CEP portal (https://www.banxico.org.mx/cep/).

Read these before doing anything:

- `docs/HANDOFF.md` — everything validated so far (how Banxico's CEP works, rules, decisions)
- `docs/DESIGN.md` — screens, flow, colors, typography, copy
- `docs/design/screens/*.png` — mockups of all screens
- `docs/design/source/*.dc.html` — mockup source (HTML) for exact copy, spacing and colors
- `docs/reference/cep_client.dart` — prototype Banxico client (port into the app)
- `assets/banks_mx_spei.json` — Banxico's institution codes

## Non-negotiable rules

1. **Never show "confirmed" unless Banxico validated the seller's account.** Always send
   the seller's saved CLABE/card/phone. Without it Banxico still says "Liquidado" but
   warns it couldn't validate the beneficiary account (scam risk).
2. **Respect Banxico's limits.** No retry loops, no bypassing the captcha, no rotating
   sessions/IPs. When Banxico asks for a captcha, show it to the user to solve.
3. **Same-bank transfers can't be verified** (they never go through SPEI). Detect them
   before querying (sender bank == receiving bank) and tell the user to check their bank app.
4. **"Not found" is never "fake".** Say "no encontrado, revisa los datos".
5. **Privacy:** accounts stay on the device (`flutter_secure_storage`), OCR runs on-device
   (Google ML Kit, bundled model), no backend for the MVP.
6. **Independent app:** don't use government branding or colors; keep the disclaimer
   "App independiente. No es una app oficial de Banxico ni del Gobierno de México."

## Stack

Flutter (Dart), Android + iOS. Suggested packages: `dio` + `cookie_jar` (Banxico session
cookies), `html` (parse responses), `google_mlkit_text_recognition` (bundled model),
`camera`, `flutter_secure_storage`, `shared_preferences`.

UI copy is in Spanish (Mexico). Code, comments and docs in English.
