# T-003A - Brief Master Reference (DES-1 -> GPT-1)
Acuan: docs/Mythweaver_Visual_Style_Bible_v1.0.md (bagian 2-4, 9-10)

## Tujuan
4 kandidat dengan gaya sama dan subjek berbeda. User memilih 1 sebagai kunci gaya (rendering, warna, cahaya, material).

## Aturan
- Satu alat/model untuk keempatnya; 1 gambar per prompt dulu.
- Rasio 16:9, minimal 1920x1080 (atau terbesar yang tersedia, catat ukurannya).
- Tanpa teks, logo, UI, nama karakter IP, nama seniman hidup, atau gambar referensi berkarakter IP (moodboard user JANGAN diunggah).

## Awalan prompt (dipakai persis di semua kandidat)
Semi-realistic painterly dark medieval fantasy illustration, cinematic atmospheric lighting, sophisticated fantasy RPG concept art, detailed hand-painted textures, natural anatomy, realistic material rendering, muted emerald green and earthy color palette, subtle antique gold accents, atmospheric depth, cohesive visual identity, refined painterly brushwork.

## Subjek
01. A human fighter in worn steel and leather, three-quarter view, standing at a mossy ruined gateway, face clearly lit, calm resolve.
02. Vast forgotten kingdom ruins in a misty forest, broken stone arches, roots, one small lantern-lit path as focal point, no characters.
03. A stone crypt chamber, a goblin scout with a crude blade crouching beside an old altar, torchlight, clear silhouette.
04. An elf ranger and a dwarf cleric resting at a small campfire among old standing stones at dusk, weathered cloth, wood and metal.

## Negative prompt
pixel art, anime, manga, cartoon, chibi, futuristic technology, modern clothing, oversaturated colors, plastic 3D render, excessive bloom, watermark, logo, signature, random text, UI elements

## File
- Kandidat: assets/art/references/candidate_master_01.png s.d. _04.png
- Terpilih: salin jadi assets/art/references/master_style.png
- Tambahkan file kosong assets/art/references/.gdignore supaya Godot tidak mengimpor referensi.

## Ledger (per kandidat)
ID, file, alat/model, tanggal, prompt lengkap, paket, tautan ToS + tanggal cek, komersial ya/tidak/cek.
Setelah user memilih: isi bagian "Style lock".

## Kriteria selesai
- [ ] 4 kandidat, anatomi/senjata tidak rusak, tanpa teks/watermark
- [ ] Gaya keempatnya terlihat satu keluarga
- [ ] Wajah dan siluet tetap terbaca saat gambar dikecilkan ke lebar ~400 px
- [ ] User memilih 1; master_style.png tersimpan; ledger terisi
