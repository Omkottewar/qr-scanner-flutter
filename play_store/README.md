# Play Store assets

Pre-rendered PNGs ready to upload to the Play Console:

| File | Size | Purpose |
|---|---|---|
| `01_home.png` | 1080×1920 | Hero — "Rescue in 10 seconds" |
| `02_create_qr.png` | 1080×1920 | Setup — "Set it up in minutes" |
| `03_sticker.png` | 1080×1920 | Product — "Your rescue sticker" |
| `04_login.png` | 1080×1920 | Trust — "OTP login. Zero clutter." |
| `05_my_qr.png` | 1080×1920 | Manage — "All your QRs, one tap" |
| `06_profile.png` | 1080×1920 | Security — "Fingerprint-locked" |
| `feature_graphic.png` | 1024×500 | Store feature graphic |
| `fold_10x16_portrait.png` | 1200×1920 | Foldable cover screen (10:16) |
| `fold_1x1_square.png` | 1920×1920 | Foldable unfolded (1:1) |
| `fold_4x3_landscape.png` | 1600×1200 | Foldable unfolded landscape (4:3) |

Upload order 01 → 06 for the phone screenshots section; feature graphic goes in its own slot. The three `fold_*` PNGs satisfy the Play Console foldable-device aspect-ratio requirement (1:1, 4:3, 10:16). If you'd rather skip foldable support, the alternative is to opt out of foldable form-factor coverage in the Play Console device catalog.

## Regenerate / edit

Sources are HTML in `_src/`, rendered with headless Chrome:

```powershell
./_src/render.ps1
```

To tweak a caption or layout, edit the corresponding `screen_NN_*.html`, then re-run. Shared styles (phone frame, brand gradient, bottom nav) live in `_src/style.css`.
