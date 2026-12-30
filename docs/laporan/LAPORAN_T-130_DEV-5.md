# LAPORAN T-130 (DEV-5) - How to Play + info skill/spell
Basis: main c255ce0.

## Dikerjakan
- main_menu.gd: tombol HOW TO PLAY. Tombol menu diperkecil (88 -> 76, jarak 16 -> 10) supaya 6 tombol muat di 720.
- scripts/main/how_to_play.gd (baru): giliran, move, action, bonus action, d20 vs AC, saving throw. Bisa di-scroll.
- combat_hud.gd: tombol "i" di menu ACTION / BONUS ACTION (juga saat skill disabled). Membuka kotak penjelasan, tidak memakai aksi.
  Angka spell dari spell_database.gd, potion dari item_database.gd. Jarak memakai range_tiles (yang dipakai game).

## Tes
Godot 4.8 (Linux, headless): 81 + 12, Gagal 0, tanpa SCRIPT ERROR.
Screenshot 1280x720: menu, How to Play, submenu, kotak info. Belum dicek di HP.

## Data dari main.gd / database (kebutuhan)
- Angka Rage (+2 damage, 2x pakai), Second Wind (1d10 + level), Sneak Attack (1d6) masih konstanta di main.gd,
  tidak ada di database. Info Rage dan Second Wind sengaja tanpa angka (sisa Rage sudah tampil di tombol).
  Saran: DEV-3 pindahkan angka ke ability_database.gd, DEV-1 membaca dari sana, lalu info menampilkannya.
- Bonus spell attack, spell save DC, dan modifier heal per karakter tidak ditampilkan (perlu dikirim main.gd).
- main.gd tidak diubah.

## Catatan
- Teks baru pakai tr(), bahasa Inggris seperti teks game lain.
- Skill pasif (Sneak Attack, Martial Arts) tidak punya tombol di menu, jadi tidak punya info.
