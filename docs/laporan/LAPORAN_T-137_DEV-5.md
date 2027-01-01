# LAPORAN T-137 (DEV-5) - summary spell dan fitur di info combat
Basis: main ec54b41. File diubah: scripts/main/combat_hud.gd.

## Dikerjakan
- Info spell: summary dari spell_database.gd di baris pertama, lalu angka seperti sebelumnya.
- Override teks: shield (tidak menyebut blok Magic Missile), sacred_flame (tidak menyebut cover).
- Info fitur: angka dari ability_database.gd (Rage, Second Wind, Divine Smite). Flurry of Blows memakai summary database.
- Summary fitur lain TIDAK dipakai karena menjanjikan lebih dari yang jalan, mis. Rage (advantage Strength),
  Step of the Wind (lompat), Action Surge / Turn Undead / Wild Shape (per short rest), Divine Smite (fiend).
  Dipakai teks ACTION_INFO yang sesuai main.gd.
- Eldritch Blast (Warlock level 2): ditambah keterangan Agonizing + Repelling Blast.

## Tes
Godot 4.8 (Linux, headless): 81 + 12, Gagal 0, tanpa SCRIPT ERROR.
Cek tambahan: teks info 12 class di level 2, tanpa entri kosong. Belum dicek visual / di HP.

## Catatan
- Fitur pasif (Jack of All Trades, Unarmored Movement, Fighting Style) tidak punya tombol, jadi tidak punya info.
- Preserve Life / Turn Undead: jarak dan pemakaian masih konstanta di main.gd (DEV-3: bisa dipindah ke database).
