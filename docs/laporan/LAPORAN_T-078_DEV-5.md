# LAPORAN T-078 (DEV-5) - SFX dadu + tombol
Basis: main e18d7f3.

## Sudah ada (tidak dibuat ulang)
- Serangan: sfx.play_attack(), sudah dipanggil main.gd (kena/meleset per gaya serangan).
- Menang/kalah: sfx.play("victory") / sfx.play("defeat"), sudah dipanggil main.gd.
- main.gd tidak perlu diubah.

## Ditambahkan (suara buatan lewat kode)
- sfx.gd: "dice_roll", "dice_land", "button". play() sekarang mengembalikan pemutarnya supaya bisa dihentikan.
- dice_d20.gd: bunyi guling saat play_d20(); bunyi mendarat di land() (termasuk saat di-skip, guling dihentikan).
  Berlaku untuk dadu combat dan skill check di prolog.
- combat_hud.gd: klik untuk semua tombol HUD (lewat make_button).

## Tes
Godot 4.8 (Linux, headless): 65 + 12, Gagal 0, tanpa SCRIPT ERROR (sebelum dan sesudah).
Cek tambahan: tiga suara terbentuk, skip menghentikan bunyi guling.

## Belum dicek
Suara belum didengar (headless). Director perlu tes di PC + HP: volume, karakter bunyi, dadu di-skip dan tidak.

## Di luar tiket (kebutuhan)
- Tombol di main_menu, character_select, prologue, credits, dan panel hasil di main.gd belum berbunyi.
  Perlu tiket DEV-2 / DEV-1 bila diinginkan.
- SFX belum punya pengaturan volume (hanya musik).
