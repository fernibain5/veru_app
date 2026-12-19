# Veru — Handoff

Status as of 2026-12-19: idea validated, Banxico lookup proven manually, screens mocked
up, name chosen. Next step: scaffold the Flutter app.

## 1. Product

- **What:** free app that tells a seller whether an interbank SPEI transfer really
  arrived in their account, by checking Banxico's CEP portal.
- **Who:** Mexican sellers (Marketplace, small shops, counter staff) who receive
  "comprobantes" that may be fake.
- **Why:** fake transfer receipts are a growing scam in Mexico ("depósito fantasma").
- **Scope (MVP):** interbank transfers only, free, no backend, no accounts/login.
- **Name:** **Veru** (store title idea: "Veru – Verifica transferencias").
  - IMPI (MARCia) check: exact "VERU" marks belong to Veru Inc. in class 5 (pharma);
    nothing found in software/financial classes. Not legal clearance.
  - veru.mx and veru.com.mx were available; veru.app is taken.
  - Rejected: Okeo (pending IMPI application in class 42, Nov 2026), Palomita
    (Walmart's "PALOMITO" in class 36; domains taken).

## 2. Banxico CEP — how it works (validated Dec 17, 2026)

**Endpoint:** `POST https://www.banxico.org.mx/cep/valida.do`
`Content-Type: application/x-www-form-urlencoded; charset=UTF-8`
Response: small HTML fragment (~4 KB), ~100–350 ms.

| Field | Value |
|---|---|
| `tipoCriterio` | `T` = clave de rastreo, `R` = número de referencia |
| `fecha` | `DD-MM-YYYY` (date the payment was actually made) |
| `criterio` | the clave de rastreo |
| `emisor` | sending bank code (e.g. `40012` BBVA MEXICO) |
| `receptor` | receiving bank code (e.g. `40638` NUBANK) |
| `cuenta` | receiving CLABE / debit card / 10-digit phone (**always send it**) |
| `receptorParticipante` | `0` ("Pago a Banco" unchecked) |
| `monto` | e.g. `1000.00` |
| `captcha` | `c` until Banxico asks for a real captcha |
| `tipoConsulta` | `0` = status, `1` = download CEP (use `0`) |

Bank list: 97 institutions in `assets/banks_mx_spei.json`. Banxico also serves it
per date at `/cep/instituciones.do?fecha=DD-MM-YYYY` — load from remote config later.
The first 3 digits of a CLABE identify the bank (e.g. 638 = Nu, 012 = BBVA).

### Responses (classify by text)

| Response text contains | Meaning | UI |
|---|---|---|
| "se identificó el siguiente pago" + "Estado del pago en Banxico Liquidado" + "Cuenta Beneficiaria <CLABE>" | Settled into the seller's account | ✅ Pago confirmado |
| same, but "no se pudo validar la Cuenta Beneficiaria" | Settled, account not validated | ⚠️ never ✅ (only happens if account omitted) |
| "En proceso" | SPEI has it, not settled yet | ⏳ re-check later |
| "Operación no encontrada" | Not found (wrong data, other account, same-bank, or fake) | ❌ No encontrado, revisa los datos |
| "La imagen de seguridad no fue ingresada correctamente" | Captcha required | Show captcha sheet |
| "ha excedido el número máximo de consultas" | Hard block | Wait, save pending check |
| `meta:stats=ERR` | Invalid input | Validation error |

### Real tests

| Test | Result |
|---|---|
| Real BBVA → Nu $1,000, no account | Liquidado + "couldn't validate beneficiary account" |
| Same, with correct Nu CLABE | Liquidado + Cuenta Beneficiaria shown, no warning ✅ |
| Same, CLABE with 2 digits changed | Operación no encontrada (so someone else's real receipt fails) |
| Fake clave | Operación no encontrada |

### Gotchas

- **Date:** BBVA's receipt said "18 diciembre" (clave contained `261218`), but Banxico
  only found it with `17-12-2026`, the real calendar day. Use the payment day; if not
  found, retry once with the adjacent day.
- **Rate limit:** after ~5 quick queries Banxico required the image captcha; a few more
  gave the hard block. The block cleared within ~30 minutes. Exact window unknown.
- **Captcha:** image at `/cep/stickyImg?b_capt=<n>`, tied to the session cookie. Use a
  cookie jar so the image and the resubmitted query share a session. Solve = resend with
  `captcha=<5 chars>`.
- **Same-bank transfers** (BBVA → BBVA, Nu → Nu…) never go through SPEI: no clave de
  rastreo, only an internal "folio". Banxico can't see them. Detect before querying.
- Banxico has no official API; the form can change. Keep the client isolated, keep URLs
  and field names in remote config later, and log unexpected responses.
- Unverified: whether a wrong **amount** also returns "no encontrada" (likely).

## 3. App decisions

- **Onboarding:** required step to save at least one receiving account (CLABE, card or
  phone). Bank auto-detected from CLABE prefix; CLABE check digit validated locally.
- **Multiple accounts**, one default.
- **Storage:** accounts in `flutter_secure_storage`; settings in `shared_preferences`;
  history later in an encrypted local DB. On iOS, clear Keychain on first launch of a
  fresh install. Exclude secure storage from Android auto-backup.
- **OCR:** on-device Google ML Kit text recognition, **bundled** model (works on Huawei
  without Google Play Services). Live camera scanning, frame voting, user can edit fields.
  Counter use case: amount typed by cashier, date = today, account saved, so OCR only
  needs clave de rastreo + sending bank.
- **No cloud AI / no backend in MVP.** Possible later: cloud vision fallback behind a
  backend with per-device limits.
- **Query hygiene:** validate before querying, cache results, local cooldown (~15 s),
  one query per check.

## 4. Screens (see docs/DESIGN.md)

1. Bienvenida · 2. Agregar cuenta · 3. Inicio · 4. Escáner · 5. Revisar datos ·
6. Resultado confirmado · 6b. Otros resultados · 7. Captcha · 8. Mis cuentas · 9. Ajustes

## 5. Suggested build order

1. Flutter scaffold, theme from DESIGN.md, routing.
2. `CepClient` (port `docs/reference/cep_client.dart` to `dio` + `cookie_jar`) with unit
   tests on saved HTML responses.
3. Accounts: CLABE validation + bank detection + secure storage + onboarding.
4. Manual entry → Review → Result flow (works end to end without OCR).
5. Captcha sheet + rate-limit handling.
6. Scanner with ML Kit (BBVA, Banorte, Santander, Banamex, Nu, Mercado Pago first).
7. Settings, privacy notice, store listing.

## 6. Context

Built in public on LinkedIn ("Week 0/1 of building an app in public") to attract job
offers and earn modest revenue. Possible later paid tier for businesses (email-forwarded
bank alerts for same-bank coverage, collection CLABEs) — out of MVP scope.
