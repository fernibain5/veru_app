# Veru — Design spec

Live mockup canvas (private to the owner): https://claude.ai/artifact/6aHuSZDa8rjBVrPabG2LEV
Static copies: `docs/design/screens/*.png` and `docs/design/source/*.dc.html`.

> The mockups still use the working name **"VerificaYa"**. Replace it with **Veru**
> everywhere. The sample clave de rastreo in the source is fake.

## Look

- Phone frame: 390 × 844 (iPhone 14 size). Content padding 24 px, top ~56 px.
- Corner radius: cards 14–20 px, buttons 14–16 px, big CTA tile 24 px.
- Touch targets ≥ 44 px. Primary buttons 56 px tall.
- Icons: simple stroke icons (2 px), no emoji.

### Colors

| Token | Hex | Use |
|---|---|---|
| ink | `#0E1B24` | main text |
| textSecondary | `#3E4C56` | body text |
| textMuted | `#55636D` | captions, labels |
| background | `#F7F8F6` | screen background |
| surface | `#FFFFFF` | cards, inputs |
| border | `#DDE3E6` / input `#C9D2D7` | card and input borders |
| primary | `#0F5C6E` | primary buttons, links, focus |
| primaryDark | `#0A4251` | pressed/hover |
| primaryTint | `#E6F1F3` | info callouts, badges |
| accent | `#F2B441` | the big "Escanear" tile (dark text on it) |
| success | `#1E7A46` on `#E3F3EA` (title `#134D2D`) | ✅ confirmed |
| warning | `#B26A00` on `#FFF6E3`, border `#F2D38C`, text `#5C3A00` | ⏳ en proceso, notices |
| danger | `#B42318` on `#FDECEA`, border `#F4B4AD`, text `#7A1A12` | ❌ no encontrado |
| info | `#1F5FAD` on `#E8F0FA`, border `#B6CCEA`, text `#173F70` | ℹ️ mismo banco |
| scannerBg | `#0B1419` / panels `#17232A` | camera screen |

Don't use the Gobierno de México palette (guinda/dorado/verde).

### Typography

- Headings: **Space Grotesk** 700 (screen titles 24–28 px, hero 34 px, amount 40 px).
- Body/UI: **Inter** 400/500/600 (body 15–17 px, labels 13–14 px, captions 12 px).

## Screens and flow

```
Bienvenida → Agregar cuenta → Inicio ─┬→ Escáner → Revisar datos → Resultado
                                      └→ Capturar manualmente ──┘        │
                         Captcha (sheet, only when Banxico asks) ←───────┘
Inicio → Ajustes, Inicio → Mis cuentas → Agregar cuenta
```

1. **Bienvenida** — logo, "¿Ya te pagaron? Confírmalo con Banxico.", two benefits
   (data stays on phone; works between different banks), "Empezar", disclaimer.
2. **Agregar cuenta** — "¿Dónde recibes tus pagos?", input for CLABE / tarjeta /
   celular with live validation ("CLABE válida · 18 dígitos"), detected bank card
   ("Banco detectado: NUBANK · por los dígitos 638"), optional nickname, privacy note,
   "Guardar cuenta". Required before using the app.
3. **Inicio** — app name + settings button; teal card "Verificando pagos a Nu personal
   ••6789 · Cambiar"; big accent tile "Escanear comprobante"; secondary "Capturar
   manualmente"; note: only verifies transfers between different banks.
4. **Escáner** — dark camera view, corner-bracket frame, "No hace falta tomar foto",
   chips that turn green as fields are read (Clave de rastreo, banco, monto, fecha),
   torch button, "Capturar a mano".
5. **Revisar datos** — editable clave de rastreo, fecha, monto, banco que envía
   (dropdown), receiving account card with "Cambiar", date notice when the receipt's
   date differs, "Verificar con Banxico". Same-bank → show the ℹ️ notice instead of querying.
6. **Resultado confirmado** — green hero: check, "Pago confirmado", amount, "Banxico lo
   reporta como Liquidado en tu cuenta…"; details (envía, recibe, hora, clave); note
   that the balance may take minutes to show; "Verificar otro pago", "Volver al inicio".
6b. **Otros resultados** — ⏳ En proceso ("No entregues el producto todavía", re-check
   button), ❌ No encontrado ("Revisar datos"), ℹ️ Mismo banco.
7. **Captcha** — bottom sheet: "Banxico pide confirmar que eres una persona", captcha
   image + refresh, 5-character input, "Continuar verificación", note about saving the
   check if Banxico blocks.
8. **Mis cuentas** — list with bank badge, nickname, masked account, default badge,
   "Agregar cuenta".
9. **Ajustes** — Mis cuentas, Cómo funciona, Aviso de privacidad, link to Banxico CEP,
   disclaimer, "Borrar todos mis datos", version.
