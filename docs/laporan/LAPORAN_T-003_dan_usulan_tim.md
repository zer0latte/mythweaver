# LAPORAN T-003 - DES-1 -> PM
- Tanggal: 23 Des 2026
- Akun: DES-1
- File: brief T-003A; master_style.png (dari kandidat A); laporan ini
- Ringkasan: GPT-1 baru menghasilkan kandidat A. User memilih A (Human Fighter, gerbang reruntuhan berlumut) sebagai master reference.

| Kandidat | Status |
|---|---|
| A - Human Fighter | tersedia, DIPILIH user |
| B - Forgotten Kingdom | belum berhasil dihasilkan |
| C - Goblin Scout | belum berhasil dihasilkan |
| D - Elf Ranger & Dwarf Cleric | belum berhasil dihasilkan |

- Hasil tes user: A dipilih
- Commit: belum; pesan: "[DES-1][T-003] master reference kandidat A"
- Keputusan baru: master reference = kandidat A.

## Review DES-1 (kandidat A)
- Sesuai Style Bible: painterly semi-realistis, palet emerald/earth dengan aksen emas, material dan kabut terbaca, wajah jelas. Tidak terlihat teks atau watermark.
- Ukuran 1672x941, di bawah target brief 1920x1080. Cukup sebagai referensi gaya, bukan sebagai latar layar penuh final.

## Sisa & risiko
- Kriteria "4 kandidat" tidak terpenuhi; PM mohon putuskan T-003 ditutup dengan 1 kandidat.
- Gaya belum teruji pada makhluk, lingkungan tanpa karakter, dan adegan 2 karakter (B-D). Usul: uji di awal U4.
- Ledger belum diisi (GPT-1): alat/model, tanggal, prompt, paket, ToS, status komersial, lalu Style lock.
- PNG Pngtree di assets/art/ui/cracks/ belum tercatat di ledger.

# USULAN PERSONEL (keputusan PM; usulan dari user)
| Kode | Departemen | Perubahan |
|---|---|---|
| GPT-1 | Desain (Art) | tetap |
| GPT-2 | Narasi | tetap |
| GPT-3 | Desain | pindah dari cadangan dev / brief audio |
| GPT-4 | Desain | baru |
| GPT-5 | Music & Audio | baru, mengambil brief musik & audio dari GPT-3 |

Aturan: tidak ada akun GPT di departemen Development.

## Saran DES-1 untuk wilayah file (satu file satu pemilik)
| Kode | Peran | Wilayah | Cadangan |
|---|---|---|---|
| GPT-1 | Art karakter & musuh, pemegang ledger art | assets/art/characters/, assets/art/enemies/, docs/ASSET_LEDGER.md | GPT-3 |
| GPT-3 | Art lingkungan & battle map | assets/art/environments/ | GPT-4 |
| GPT-4 | Item, props, dekorasi UI | assets/art/items/, assets/art/ui/ | GPT-1 |
| GPT-5 | Musik & SFX (brief dan aset) | docs/audio/, assets/audio/ | DES-1 (brief saja) |

- GPT-3/4/5 mengirim entri ledger ke GPT-1 supaya tidak ada dua akun mengedit file yang sama.
- DEV-5 tetap memegang sfx.gd (pemasangan audio di game).
- Cadangan dev yang tadinya GPT-3 dihapus; development hanya Claude.

## Yang perlu PM ubah
Handoff 0B (tabel dan jumlah akun), catatan GPT-3 sebagai cadangan, PANDUAN_TIM.md bila memuat daftar akun.
