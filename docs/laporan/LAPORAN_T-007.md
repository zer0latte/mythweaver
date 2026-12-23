# LAPORAN T-007: B3, B4 (combat), B5

**ID:** T-007 | **Akun:** DEV-1 | **Tanggal:** 23 Des 2026 | **Commit basis:** f7aad50
**File diubah:** `scripts/main/main.gd` | **Commit:** belum | **Hasil tes user:** belum

## Perubahan
| Bug | Perbaikan |
|---|---|
| B3 | Musuh dicek berdasarkan tile, jadi tap di pojok tile juga memicu serangan (atau membuka kartu musuh bila pemain tidak terpilih). |
| B4 | Saat combat, Back mundur satu langkah. Diabaikan saat giliran musuh, token berjalan, dan layar hasil. |
| B5 | Tap tile tak terjangkau menghapus preview lama dan menampilkan "Can't reach that tile." Di keyboard, kursor tetap di tempat. |

## Tes AI
Headless Godot 4.8: semua lolos (B3, B4, B5, gerak normal, giliran musuh). Sentuhan dan tombol Back asli di HP belum diuji.

## Checklist tes user
**PC (F5)**
- [ ] Bersebelahan dengan Goblin, klik tiap pojok tile-nya: popup ATTACK muncul
- [ ] Klik Goblin dari jauh: "Target is out of range!"
- [ ] Pilih tujuan, lalu klik batu: preview hilang, pesan muncul
- [ ] Sama seperti di atas, pakai air
- [ ] Gerak, serang, END TURN, giliran musuh, RESTART, dan MAIN MENU masih normal

**HP (export APK baru)**
- [ ] Tap pojok tile Goblin saat bersebelahan: popup ATTACK muncul
- [ ] Back saat popup ATTACK atau END TURN: batal, game tidak tertutup
- [ ] Back saat submenu ACTION/BONUS: submenu tertutup
- [ ] Back saat ada preview jalur: preview hilang. Back sekali lagi: batal pilih token
- [ ] Back berkali-kali, saat giliran musuh, dan di layar hasil: game tetap terbuka
- [ ] Satu kali Back hanya mundur satu langkah
- [ ] Geser dan pinch zoom normal, tidak memicu serangan

## Keputusan baru
Back diatur hanya selama scene combat aktif (di `main.gd`), bukan lewat `project.godot`.

## Sisa / risiko
- Perilaku Back perlu dipastikan di HP.
- Back di layar menu menunggu T-011 (DEV-2).

## Catatan untuk PM
Repo `zer0latte/mythweaver` ternyata **public** (bisa di-clone tanpa login), padahal handoff menyebut private.
