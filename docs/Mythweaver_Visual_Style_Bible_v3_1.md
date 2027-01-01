# MYTHWEAVER — VISUAL STYLE BIBLE

## Version 3.1 · 1 January 2027

**Project:** Mythweaver  
**Tagline:** Weave Your Own Legend  
**Engine:** Godot 4.8  
**Primary target:** Android landscape, with PC support  
**Status:** Draft revision of v3.0 (waist-up class portraits, 1 image per request), awaiting director approval

---

## Contents

- 1. Purpose
- 2. Core Art Direction
- 3. Color System
- 4. Lighting and Atmosphere
- 5. Character Artwork
- 6. Enemy and Creature Artwork
- 7. Environment Artwork
- 8. UI Visual Language
- 9. AI Art Generation Workflow
- 10. Master Prompt Template
- 11. Godot Asset Preparation
- 12. Quick Checklist
- 13. Magic Items and Quest Items
- 14. File Naming and Asset Rules
- 15. Approval and Change Control

## 1. Purpose

This document defines the visual identity for Mythweaver. It is the shared reference for future artwork, UI decoration, character portraits, enemies, environments, and promotional images.

Every new asset should follow this guide unless a deliberate exception is documented. **Style reference:** the attached reference image. Where text and image disagree, ask DES-1.

The goal is a cohesive dark medieval fantasy RPG, not a collection of unrelated fantasy images.

## 2. Core Art Direction

**Approved direction (T-054): inked, cel-shaded dark medieval fantasy.** It replaces the v1 painterly direction.

### Rendering characteristics

* Firm dark ink outlines: heaviest on the outer silhouette, thinner for inner folds and details.
* Cel shading with clear shadow edges: base color, one or two shadow steps, a small highlight. No soft airbrush blending.
* Mild heroic proportions (strong jaw, broad shoulders, slightly enlarged armor) on believable anatomy.
* Saturated color and high contrast (director decision, T-062); no neon.
* Flat-faceted texture on steel, leather and cloth, used sparingly; large shapes stay clean.
* One warm key light from upper side, deep shadows, faces clearly lit.

### Avoid

* Pixel art, anime/manga, chibi, rubber-hose or children's cartoon styling.
* Soft painterly blending, photorealism, glossy 3D renders.
* Neon colors, heavy bloom, lens flare.
* Modern or futuristic elements, text, logos, watermarks, signatures.
* Imitating any named artist, comic, game or studio.

## 3. Color System

UI colors (same as T-048), used on every screen:

|Color name|Hex|Primary use|
|-|-|-|
|Night Slate|`#161B1A`|Main background|
|Panel Slate|`#1F2725` (88% opacity)|UI panels and cards|
|Emerald|`#3F5E4A`|Primary buttons and accents|
|Antique Gold|`#C9A867`|Titles, borders, selected states|
|Parchment|`#E8E0CC`|Main text|
|Sage Grey|`#A9B0A3`|Secondary text|

### Palette rules

1. Antique gold is an accent, not a large-area fill.
2. Text must stay readable against its background.
3. Combat indicators (damage, danger, enemy) may use red; menu, character select and narration screens do not.
4. Artwork uses natural material colors (forest green, earth brown, steel), richer than the UI but never neon.

### Ink and shadow

Outline `#14100E` · deep shadow `#1F1714` · warm key light `#F2B25C` · cool night light `#4A6491` · parchment highlight `#F0DDB8`.

### Materials

|Material|Shadow|Base|Highlight|
|-|-|-|-|
|Leather|`#3A2418`|`#6B4228`|`#9A6A3F`|
|Steel|`#3B4046`|`#747B80`|`#C3C8C6`|
|Linen|`#8F7A5C`|`#CDB58C`|`#EBDAB4`|
|Forest cloth|`#1F2C1F`|`#3F5232`|`#6E7F49`|
|Red cloth|`#4A1B17`|`#8A3226`|`#BC5A3C`|
|Gold trim|`#6E5124`|`#C9A867`|`#F2CF7A`|
|Stone|`#2B2B2E`|`#585660`|`#8C877F`|

### Race palettes (from the approved race art)

|Race|Skin or scale|Hair|Accent|
|-|-|-|-|
|Human|`#C98A5E`|`#6A3A22`|brown, moss green|
|Elf|`#E3B995`|`#D9C08A`, `#3A2618`|deep green, gold|
|Half-Elf|`#B9774A`|`#2A1C16`, `#D8D2C4`|rust red, ivory|
|Dwarf|`#C4835A`|`#9C421F`|slate blue, bronze|
|Halfling|`#D9996A`|`#8A3E20`|olive, russet|
|Gnome|`#E0A579`|`#B0471F`|green, red scarf|
|Half-Orc|`#8A8A52`|`#24201C`, `#6E2F20`|drab brown|
|Tiefling|`#A4404C`, `#8E3F6A`|`#2C1A2E`|charcoal, wine|
|Dragonborn|`#A83A22`, `#6E86A6`|horns `#CDB58C`|green, red cloak|

### Class accents

|Class|Accent|Class|Accent|
|-|-|-|-|
|Barbarian|`#8A3226`|Monk|`#C57B2D`|
|Bard|`#7C4A86`|Paladin|`#C9A867`|
|Cleric|`#D8D2C4`|Ranger|`#3F5E4A`|
|Druid|`#6E7F49`|Rogue|`#3B3F4A`|
|Fighter|`#747B80`|Sorcerer|`#B23A48`|
|Warlock|`#57336B`|Wizard|`#35528C`|

### Time of day

|Time|Sky|Ground and shadow|Light|
|-|-|-|-|
|Dusk|`#E07B35`|`#3A2A28`|`#F2B25C`|
|Night|`#1B2745`|`#121826`|`#4A6491`, fire `#F28C28`|
|Morning|`#A9BBD0`|`#4A4A45`|`#F5D9A0`|
|Interior|`#2A1D16`|`#17100D`|candle `#E8A04A`|

### Combat effects

Damage `#D9382E` · heal `#4FBF6A` · fire `#F2742B` · frost `#7FC8E8` · force `#9B6BE0` · radiant `#F7E08A` · necrotic `#5C8F5A`.

### Class portrait colors

Main cloth uses the class accent hex. Cloth patterns and trim use the race accent from the race palette table.

### Class portrait variation

* Small races (dwarf, halfling, gnome) use small or one-handed equipment only.
* Barbarians have a bare chest and belly; women wear a practical chest wrap with a bare belly. All characters are adults.
* Dragonborn scale colors, tiefling skin colors, and hair colors and hairstyles of haired races may go beyond the race palette table, using natural, non-neon tones.
* Each class uses three poses, with equipment matched to the pose.

* Body build follows the class: heavy fighters are muscular, agile and support classes are lean or slender. Race proportions are kept.
* Dragonborn vary in horn, crest and frill shape and in scale pattern.

### Race art

One man and one woman, waist-up, plain travel clothes without class gear, homeland scenery behind, vertical 4:5. Keep both faces inside the middle 80% of the height. Game file: `assets/art/characters/races/race_<race>.webp`, 600x750.

## 4. Lighting and Atmosphere

* Directional light with a clear focal point; shadows are shapes with defined edges.
* Class portraits, enemies and tokens ONLY (race art is the exception, section 3): plain dark (near-black green) background, no scenery.
* Environments and narrative art: the scene fills the whole frame. Never leave a side flat or empty. Areas behind buttons or text keep real detail (stone, foliage, fog layers), only darker and lower in contrast.
* Scenes: fog and depth as two or three flat value layers, with thinner lines in the distance.
* Menu and narration art stays calm in mood and composition (T-048), with the same ink, cel shading, saturation and contrast at the focal point as character art.

## 5. Character Artwork

* Distinct silhouette, readable class identity, practical worn equipment.
* Portrait card 512x768, inked cel-shaded, waist-up, three-quarter view, on the plain dark background.
* Face in the upper third, so the round token crop (512x512) works.
* Readability test at 64 px: face, hair shape, main color block and one class marker must survive. Buckles and engravings may vanish, so never rely on them.
* Recurring characters keep face, hair, scars, costume and accent colors; attach the approved portrait as character reference.
* Vary age, face, body and expression between races and genders; do not copy the reference fighter's face.

## 6. Enemy and Creature Artwork

* Same ink and cel rendering as player characters.
* Exaggerate silhouette and head shape so goblin and skeleton are told apart at token size.
* Tokens: plain dark background, limited palette, thick outer line.

## 7. Environment Artwork

* Ancient ruins, forgotten kingdoms, forests, caves, crypts; semi-bold ink linework with cel-shaded masses.
* Battle maps: top-down, thinner lines and lower contrast than units, so tokens stand out. Keep floors plain.
* Narrative art: landscape 1920x1080, clear focal point, calm lower third for the text panel.

## 8. UI Visual Language

**The approved UI v1 layout and navigation flow must remain unchanged during visual refinement.**

Approved flow:

`Race → Class → Ability Score → Identity (portrait + gender + name) → Summary`

### UI principles

* Dark slate surfaces with emerald and restrained antique-gold accents (section 3).
* Clear hierarchy between title, body text, selected item, and navigation.
* Consistent spacing, border weight, corner treatment, and button states.
* Decorative details support the interface rather than compete with it.
* Readability and touch usability take priority over ornament.

### Background and cracks

* Cracks belong to the background layer only.
* Cracks must never cover or visually cross text, buttons, cards, portraits, or other layout elements.
* Keep cracks subtle and preferably concentrated near screen edges.
* Use transparent PNG artwork for crack overlays.
* Keep the crack layer non-interactive (`mouse_filter = Ignore` in Godot).
* If cracks reduce readability, lower their opacity or remove them from that area.

### UI artwork constraints

* Do not generate text, labels, buttons, or logos inside background artwork.
* Keep decorative assets separable from UI controls.
* Avoid bright highlights directly behind text.
* Do not alter the approved UI v1 structure without explicit approval.

## 9. AI Art Generation Workflow

Use a repeatable process rather than writing a completely new style prompt for every image.

### Step 1 — Create the master reference

Generate several candidate images using the master prompt. Select one image that best represents ink-and-cel rendering, color grading, lighting, material detail, and fantasy atmosphere.

Until a new master is approved, use the attached reference image. Save the new approved master as:

`assets/art/references/reference_master_style_01.png`

Do not use an unreviewed image as the master reference.

### Step 2 — Use the master reference

Where the chosen generator supports it, use the master image as a Style Reference for new batches.

For recurring characters, additionally use a Character Reference, subject reference, or reference sheet feature.

### Step 3 — Generate by asset category

1 image per request and at most 3 initial attachments:

1. Character portraits.
2. Enemy portraits and creature concepts.
3. Environment artwork.
4. Items and props.
5. UI decoration.

Review each batch against this Bible before importing it into Godot.

### Step 4 — Quality control

Reject or revise an image if it changes the rendering medium, uses incompatible palette or lighting, has anatomy or equipment errors, includes unwanted text or watermarks, is too busy for its intended use, or does not match the required camera and composition.

### Step 5 — Record the asset

Every production-candidate or shipped asset must be recorded in `docs/ASSET_LEDGER.md` with:

* Asset ID, filename, category, and intended use.
* Generator, model, and generation date.
* Exact prompt and reference image(s).
* License / terms checked and date checked.
* Commercial-use status and required attribution.
* Any edits or post-processing.

Do not assume free and paid tiers have identical rights. Verify the current terms of the selected service before commercial release.

## 10. Master Prompt Template

Keep the style prefix stable. Change the subject, details, and composition fields for each asset.

### Style prefix

> Graphic-novel style dark medieval fantasy illustration, firm clean dark ink outlines, cel shading with crisp shadow edges, saturated colors, high contrast, forest green and antique gold accents, mild heroic proportions, believable anatomy, worn practical materials, strong directional lighting, clean readable shapes.

For portraits add: `inked cel-shaded, waist-up, three-quarter view, plain near-black green background, vertical 2:3`.

For environments add: `scene fills the entire frame edge to edge, detail on all sides, darker lower-contrast area where UI sits, landscape 16:9`.

### Subject fields

* **Subject:** `[character / creature / environment / object]`
* **Details:** `[appearance, clothing, armor, materials, environment, mood]`
* **Composition:** `[portrait / full body / landscape / top-down environment]`
* **Intended use:** `[UI portrait / enemy portrait / prologue art / map / item]`

### Negative prompt

> pixel art, anime, manga, chibi, soft painterly blending, photorealism, 3D render, neon colors, excessive bloom, modern clothing, futuristic technology, watermark, logo, signature, text, UI elements

The negative prompt is a starting point. Adapt it to the selected generator; different tools interpret negative prompts differently.

## 11. Godot Asset Preparation

* Keep original high-quality source artwork in a clearly named source folder.
* Export game-ready images at the size actually needed by the UI or gameplay camera.
* Use PNG when transparency is required, especially for UI decorations and cutout portraits.
* Consider WebP or another supported compressed format for opaque backgrounds when quality remains acceptable.
* Avoid unnecessarily large full-screen textures on low-end Android devices.
* Test imported assets on the target device, not only in the desktop editor.
* Keep filenames descriptive and stable; reference assets through paths or data IDs rather than duplicating artwork in scripts.

## 12. Quick Checklist

1. Correct style (section 2) and palette (section 3).
2. Correct name, size and folder (section 14).
3. Readable at small size.
4. Ledger row filled.

## 13. Magic Items and Quest Items

|Item|Type|File|Look|Used in|
|-|-|-|-|-|
|Potion of Healing|magic item|`item_potion_of_healing.webp`|faceted glass flask, red liquid, cork, gold fittings|Persuasion reward, combat|
|Flamestone|quest item|`item_flamestone.webp`|rough faceted red-orange crystal, inner fire|boss, lantern|
|Flamestone Pendant|quest item|`item_flamestone_pendant.webp`|red oval gem in a gold setting on a chain; dims when the sword does not answer|Maren, ending|

Item art rules: one object, centered, filling 70-85% of a square canvas, plain near-black green or transparent background, no hands, no text. Rarity is shown by the UI frame, not by glow painted into the art. A new item gets a row here before it is drawn.

## 14. File Naming and Asset Rules

Lowercase English, underscores, two-digit version `NN`. Race keys: `human`, `elf`, `half_elf`, `dwarf`, `halfling`, `gnome`, `half_orc`, `tiefling`, `dragonborn`.

|Asset|Name|Size|Folder|
|-|-|-|-|
|Character portrait|`portrait_<class>_<race>_<male/female>_NN.png`|512x768|`assets/art/characters/`|
|Race art|`race_<race>.webp`|600x750|`assets/art/characters/races/`|
|Enemy token|`token_<creature>_<role>_NN.png`|512x512|`assets/art/enemies/`|
|Class emblem|`emblem_<class>.png`|512x512|`assets/art/ui/emblems/`|
|Item|`item_<name>.webp`|512x512|`assets/art/items/`|
|Narrative art|`illustration_<adventure>_<NN[a]>_<scene>.png`|1920x1080 (min 1536x864)|`assets/art/environments/<adventure>_<place>/`|

Rules:
- The order in a file name is fixed. `portrait_dwarf_wizard_...` is NOT read by the game.
- Narrative art is 16:9. Keep faces and key objects out of the bottom third (chat bubble) and the top 10%.
- Replacing art keeps the same file name. A new variant raises `NN`.
- No text, logo, or watermark inside any image.
- Every file gets a row in `docs/ASSET_LEDGER.md` (generator, date, prompt, license).

## 15. Approval and Change Control

* v3.1 draft: class portraits are waist-up instead of head to chest; image generation is 1 image per request.

* v2 art direction: inked cel shading (director decision, T-054). Layout and navigation rules in section 8 are unchanged.
* Replace older art in stages, keeping the same file names: fighter, ranger, wizard, bard portraits, goblin and skeleton tokens, master reference.
* Changes to the core art direction require an explicit decision and an updated Bible version.

---

**Document owner:** Mythweaver project  
**Version:** 3.1  
**Date:** 1 January 2027  
**Status:** Draft, awaiting director approval

