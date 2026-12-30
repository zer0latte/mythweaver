# LAPORAN T-126 - DEV-3 (Rage masuk save + spell_catalog.gd)

- Tanggal: 30 Des 2026
- Basis: commit da74c9c (sudah git pull). Godot 4.8 stable Linux, headless.
- File: scripts/systems/game_manager.gd (diubah), scripts/data/spell_catalog.gd + .uid (baru)
- Hasil tes: run_tests 72 tes / 1772 pemeriksaan, Gagal 0; run_stat_tests 12 / 5704, Gagal 0. Cek tambahan T-126 (di luar repo): 711, Gagal 0.
- Commit: belum (director). Pesan: "[DEV-3][T-126] Rage masuk save, spell_catalog cantrip dan level 1 SRD 5.1"

## 1. Save Rage
- rage_spent_entering dan rage_entering_id sekarang disimpan dan dimuat.
- Save lama (tanpa kunci ini) tetap bisa dimuat, Rage dianggap penuh.
- Sama seperti Second Wind: game disimpan di layar narasi, bukan di tengah combat. Kalau ditutup di tengah combat lalu Continue, Rage yang dipakai di combat itu kembali.

## 2. spell_catalog.gd
- 57 entri: 18 cantrip, 39 spell level 1. Bersama 16 entri di spell_database.gd = 73, sama dengan daftar class di SRD 5.1 (Barbarian, Fighter, Monk, Rogue tidak punya daftar spell).
- Belum disambungkan ke combat.

## Sumber angka
- PDF TIDAK terlampir di tiket ini. Gw pakai salinan SRD_CC_v5.1.pdf dari GitHub (jakemanger/dnd-srd).
- SHA-256: 2504d2a0abb0a4d491a939be4f17910a2dde0312570ab8d208080225ccf0a1f0
  Cocok dengan hash yang dipublikasikan paket TiltTek/rpg-data-srd-5.1 (packagist) untuk URL resmi
  https://media.dndbeyond.com/compendium-images/srd/5.1/SRD_CC_v5.1.pdf
- Belum dicek: unduhan langsung dari Wizards (tidak bisa diakses dari sini). Director bisa cek file resminya:
  Get-FileHash SRD_CC_v5.1.pdf -Algorithm SHA256

## Dicek otomatis ke teks PDF
- Level, daftar class, casting time, range, komponen, durasi, concentration (57 entri).
- Angka dadu (untuk d4 di Guidance, Resistance, Bane: PDF menulis "d4").

## Diisi manual dari teks PDF (tidak dicek otomatis)
- save_ability, attack, condition, max_targets, upcast selain dadu, ac_bonus, base_ac, speed, ukuran area.

## Bukan angka SRD (adaptasi / buatan, tidak bisa dicek)
- range_tiles dan size_tiles (5 ft = 1 tile; bola memakai radius).
- stage = 0 (belum dijadwalkan).
- Sentuh ditulis range_ft 5, ikut Cure Wounds.
- Nama kunci efek baru (mis. hp_pool_dice, temp_hp_dice, condition). Perlu disesuaikan saat disambungkan.
- Spell naratif (mis. Mending, Identify, Find Familiar) hanya punya data dasar.
- Tidak dicatat: ritual, rincian dan harga komponen material, syarat khusus (mis. jarak antar target Acid Splash).

## Catatan
- 16 entri lama: casting time, komponen, durasi, class cocok dengan PDF. Produce Flame di game range_ft 30 (jarak lempar); baris Range di PDF "Self".
- Semua cantrip_options di class_database.gd sekarang ada datanya.
