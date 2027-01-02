# TK-008b: Revisi tata letak dan prompt peta Ashford

Pengganti bagian 4-7 TK-008. Acuan: ADV2_KERANGKA v3, Style Bible v3.2 (disetujui director). Semua peta bergaya perkamen tanpa waktu.

## Cara pakai di akun GPT
1. 1 gambar per request, maksimal 3 lampiran (Bible bagian 9).
2. Urutan: world map dulu, setujui, lalu pakai sebagai acuan 3 desa.
3. Salin isi blok prompt apa adanya, lampirkan file yang disebut.
4. Hasil akhir: PNG 1920x1080 (minimal 1536x864), `assets/art/environments/backgrounds/`.
5. Bila hasil bukan 16:9, crop lalu cek ulang posisi marker.

## 4. World map Lembah Ashford
Lampiran: `sketsa_label_worldmap_01.png`

```text
Generic medieval parchment map, hand-drawn in dark brown-black ink on aged parchment. Pictorial map with small buildings, trees and hills seen from a high three-quarter bird's-eye view, north at the top. Firm clean ink outlines, simple flat cel-style color washes in muted forest green, earth brown, steel grey, slate blue and antique gold, clean readable shapes, parchment visible between landmarks, subtle worn edges. No time of day, no sky, no horizon, no weather, no mist, no cast sunlight. Flat, viewed straight on, landscape 16:9, the parchment fills the entire frame edge to edge.
Attachment: sketsa_label_worldmap_01.png = layout only, not style.
Subject: a narrow highland valley region. Landmarks: a ruined hilltop keep with broken walls, one intact tower with a golden lantern and a torn green banner (29%, 41%); just south of it the largest village, stone houses and a wooden palisade (29%, 52%); bare rocky hills with gullies, boulders and old quarry cuts (29%, 10%); a mill hamlet with willow trees, a water mill and a shallow river (10%, 52%); a stone quarry and shepherd hamlet with burial cairns on windy pasture (10%, 85%); the edge of a dense forest (48%, 52%); a mossy crossroads stone (55%, 58%); a marker stone where the lantern light ends (65.5%, 56%); a rickety hunter's hut deep in the forest (74%, 70%); an ancient broken temple with roots and torches (87%, 50%). Dirt paths: keep to hills; keep to village; village to mill hamlet, which ends there; mill hamlet to quarry hamlet; village to quarry hamlet; village east through forest edge to the crossroads stone; two routes from the crossroads to the hunter's hut, one direct and one past a graveyard with leaning headstones; hut to temple. Only ONE road leaves the valley, southward from the largest village to the bottom edge. A flat antique-gold wash spreads from the keep and ends at a clear curved ink line across the eastern forest (do not draw a full ring); beyond it a muted slate-blue wash.
The attached labelled sketch is a position guide only. Its dots, labels, letters, flat colors and guide lines must NOT appear in the painting. Match each landmark's center to its dot (x% from left, y% from top). Keep calm open ground around each landmark for a game marker. If the canvas is not 16:9, keep every landmark inside the central 16:9 area.
Avoid: pixel art, anime, manga, chibi, soft painterly blending, photorealism, 3D render, sunset, dusk, night scene, glowing light effects, table, scroll rods, neon colors, excessive bloom, modern buildings, text, labels, letters, numbers, compass rose, map pins, colored dots, UI elements, people close-up, watermark, logo, signature, sky, horizon
Output: 1920x1080 PNG, file name background_worldmap_01.png
```

## 5. Desa Ashford
Lampiran: `sketsa_label_village_ashford_01.png` + `background_worldmap_01.png` yang sudah disetujui

```text
Generic medieval parchment map, hand-drawn in dark brown-black ink on aged parchment. Pictorial map with small buildings, trees and hills seen from a high three-quarter bird's-eye view, north at the top. Firm clean ink outlines, simple flat cel-style color washes in muted forest green, earth brown, steel grey, slate blue and antique gold, clean readable shapes, parchment visible between landmarks, subtle worn edges. No time of day, no sky, no horizon, no weather, no mist, no cast sunlight. Flat, viewed straight on, landscape 16:9, the parchment fills the entire frame edge to edge.
Attachments: (1) the sketch for this village = layout only. (2) the approved background_worldmap_01.png = parchment, ink line and color style only; do not copy its layout.
Subject: the largest village of the valley: stone houses with wooden roofs, drawn as map illustrations, barred windows, small fields, a closed wooden palisade with exactly ONE gate at the south (50%, 82%) and a road leaving through it. Warden's office, a sturdy two-storey house (50%, 30%); small chapel (75%, 28%) with its graveyard directly behind it to the northeast, soil churned and disturbed; village well in the central square (48%, 55%); storehouse with crates (24%, 45%). A faint flat antique-gold wash along the top edge marks the lantern light; no tower.
The attached labelled sketch is a position guide only. Its dots, labels, letters, flat colors and guide lines must NOT appear in the painting. Match each landmark's center to its dot (x% from left, y% from top). Keep calm open ground around each landmark for a game marker. If the canvas is not 16:9, keep every landmark inside the central 16:9 area.
Avoid: pixel art, anime, manga, chibi, soft painterly blending, photorealism, 3D render, sunset, dusk, night scene, glowing light effects, table, scroll rods, neon colors, excessive bloom, modern buildings, text, labels, letters, numbers, compass rose, map pins, colored dots, UI elements, people close-up, watermark, logo, signature, sky, horizon
Output: 1920x1080 PNG, file name background_village_ashford_01.png
```

## 6. Willowford
Lampiran: `sketsa_label_village_willowford_01.png` + `background_worldmap_01.png` yang sudah disetujui

```text
Generic medieval parchment map, hand-drawn in dark brown-black ink on aged parchment. Pictorial map with small buildings, trees and hills seen from a high three-quarter bird's-eye view, north at the top. Firm clean ink outlines, simple flat cel-style color washes in muted forest green, earth brown, steel grey, slate blue and antique gold, clean readable shapes, parchment visible between landmarks, subtle worn edges. No time of day, no sky, no horizon, no weather, no mist, no cast sunlight. Flat, viewed straight on, landscape 16:9, the parchment fills the entire frame edge to edge.
Attachments: (1) the sketch for this village = layout only. (2) the approved background_worldmap_01.png = parchment, ink line and color style only; do not copy its layout.
Subject: a small mill hamlet among willow trees at a shallow river that runs across the lower part (about 70-80% height). A narrow mill race branches from the river, loops up past the mill and rejoins it; the large water wheel sits IN this race. Water mill (30%, 32%); grain barn (72%, 28%); small market stall just southeast of the mill (40%, 55%); plank bridge beside a shallow ford across the river (52%, 75%); small riverside chapel with a bell on the north bank (80%, 62%). Dirt roads leave to the east and to the south. No palisade, no stone bridge.
The attached labelled sketch is a position guide only. Its dots, labels, letters, flat colors and guide lines must NOT appear in the painting. Match each landmark's center to its dot (x% from left, y% from top). Keep calm open ground around each landmark for a game marker. If the canvas is not 16:9, keep every landmark inside the central 16:9 area.
Avoid: pixel art, anime, manga, chibi, soft painterly blending, photorealism, 3D render, sunset, dusk, night scene, glowing light effects, table, scroll rods, neon colors, excessive bloom, modern buildings, text, labels, letters, numbers, compass rose, map pins, colored dots, UI elements, people close-up, watermark, logo, signature, sky, horizon
Output: 1920x1080 PNG, file name background_village_willowford_01.png
```

## 7. Cairnholt
Lampiran: `sketsa_label_village_cairnholt_01.png` + `background_worldmap_01.png` yang sudah disetujui

```text
Generic medieval parchment map, hand-drawn in dark brown-black ink on aged parchment. Pictorial map with small buildings, trees and hills seen from a high three-quarter bird's-eye view, north at the top. Firm clean ink outlines, simple flat cel-style color washes in muted forest green, earth brown, steel grey, slate blue and antique gold, clean readable shapes, parchment visible between landmarks, subtle worn edges. No time of day, no sky, no horizon, no weather, no mist, no cast sunlight. Flat, viewed straight on, landscape 16:9, the parchment fills the entire frame edge to edge.
Attachments: (1) the sketch for this village = layout only. (2) the approved background_worldmap_01.png = parchment, ink line and color style only; do not copy its layout.
Subject: a stone quarry and shepherd hamlet on open pasture, bent grass, no palisade. Blacksmith workshop with a small inked smoke curl (30%, 48%); sheep pens of dry stone (55%, 68%); old mine entrance in a rock face at the east (80%, 40%); ancient burial cairns, piled stones, on a rise above the hamlet (52%, 18%); low dry-stone houses (22%, 72%). A dirt track leaves toward the north.
The attached labelled sketch is a position guide only. Its dots, labels, letters, flat colors and guide lines must NOT appear in the painting. Match each landmark's center to its dot (x% from left, y% from top). Keep calm open ground around each landmark for a game marker. If the canvas is not 16:9, keep every landmark inside the central 16:9 area.
Avoid: pixel art, anime, manga, chibi, soft painterly blending, photorealism, 3D render, sunset, dusk, night scene, glowing light effects, table, scroll rods, neon colors, excessive bloom, modern buildings, text, labels, letters, numbers, compass rose, map pins, colored dots, UI elements, people close-up, watermark, logo, signature, sky, horizon
Output: 1920x1080 PNG, file name background_village_cairnholt_01.png
```

## Cek hasil
- [ ] Tiap tempat ada di posisi dan arah yang diminta.
- [ ] Tidak ada teks, titik, atau garis bantu dari sketsa.
- [ ] Jalur world map tersambung sesuai daftar; hanya satu jalan keluar lembah (selatan).
- [ ] Tampilan perkamen, tanpa suasana waktu.
- [ ] Batas cahaya terbaca; kuil dan pondok di sisi luar.
- [ ] Willowford: roda kincir menyentuh air.
- [ ] Tempat terbaca di layar HP; empat peta satu gaya.
