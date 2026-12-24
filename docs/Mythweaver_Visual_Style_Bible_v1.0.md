# MYTHWEAVER — VISUAL STYLE BIBLE
## Version 1.0 · 23 December 2026

**Project:** Mythweaver  
**Tagline:** Weave Your Own Legend  
**Engine:** Godot 4.8  
**Primary target:** Android landscape, with PC support  
**Status:** Core visual direction confirmed by the project owner

---

## 1. Purpose

This document defines the visual identity for Mythweaver. It is the shared reference for future artwork, UI decoration, character portraits, enemies, environments, and promotional images.

Every new asset should follow this guide unless a deliberate exception is documented. The goal is a cohesive dark medieval fantasy RPG, not a collection of unrelated fantasy images.

## 2. Core Art Direction

**Approved direction: Semi-realistic painterly dark medieval fantasy.**

The visual language should feel atmospheric, grounded, mysterious, and adventurous. It should read as medieval fantasy rather than modern, sci-fi, or contemporary.

### Rendering characteristics
- Semi-realistic proportions and believable anatomy.
- Visible but controlled painterly brushwork.
- Natural material rendering: worn steel, leather, cloth, wood, stone, bone, and aged parchment.
- Cinematic directional lighting with restrained highlights.
- Atmospheric depth, subtle fog, and environmental storytelling.
- Cohesive contrast and color grading across assets.
- Detailed enough to reward inspection, but not so busy that gameplay information becomes hard to read.

### Avoid
- Pixel art, anime, manga, cartoon, or chibi styling.
- Plastic-looking 3D renders or overly glossy surfaces.
- Excessive bloom, lens flare, or magical particles.
- Neon or oversaturated colors.
- Modern clothing, technology, or futuristic architecture unless explicitly required by a story brief.
- Random text, logos, watermarks, or signatures baked into artwork.

## 3. Color System

The palette is based on dark emerald, forest green, aged gold, parchment, and earthy neutrals.

| Color name | Hex | Primary use |
|---|---|---|
| Deep Emerald | `#092018` | Main backgrounds and dark atmosphere |
| Forest Green | `#173B2D` | UI panels and secondary surfaces |
| Moss Green | `#42634B` | Subtle highlights and secondary accents |
| Antique Gold | `#C6A65C` | Borders, selected states, ornaments, emphasis |
| Parchment | `#D5C9A7` | Main text and light details |
| Earth Brown | `#514537` | Leather, wood, stone warmth, neutral accents |

### Palette rules
1. Deep emerald and forest green should dominate the UI.
2. Antique gold is an accent, not a large-area fill.
3. Parchment text must remain readable against its background.
4. Artwork may use natural colors beyond this palette, but overall color grading should remain muted and cohesive.
5. Avoid making every object green or gold; believable material colors are important.

## 4. Lighting and Atmosphere

- Prefer directional, cinematic light with a clear focal point.
- Use soft ambient fill to preserve readable shadows.
- Fog should add depth, not obscure characters or important objects.
- Keep highlights controlled; gold and magic effects should not overpower the scene.
- Use darker edge treatment or vignette sparingly.
- Background texture must remain subordinate to UI content.

## 5. Character Artwork

Characters should have distinct silhouettes, readable class identity, believable anatomy, and practical equipment. Clothing and armor should suit a medieval fantasy world and show convincing materials, age, and craftsmanship.

### Portrait guidance
- Default portrait composition: square or vertical.
- Prefer head-and-shoulders or three-quarter framing unless a full-body view is requested.
- Keep the face clearly visible and well lit.
- Use a simple atmospheric background that does not compete with the subject.
- Leave breathing room for circular or ornamental portrait frames when needed.

### Recurring characters
1. Establish one approved master portrait or character reference sheet.
2. Reuse the same reference image and reference settings where supported by the generator.
3. Keep facial structure, hair, scars, costume details, and color accents consistent.
4. Record intentional changes in the asset brief.

A seed alone is not a reliable character-consistency system.

## 6. Enemy and Creature Artwork

- Use distinct silhouettes and readable threat identity.
- Maintain believable anatomy, even for fantastical creatures.
- Give each creature a coherent material and color story.
- Preserve enough contrast to identify the creature's shape.
- Match the painterly rendering and lighting language used for player characters.

## 7. Environment Artwork

### World identity
Mythweaver environments may include ancient ruins, forgotten kingdoms, medieval fortifications, settlements, forests, caves, crypts, and dungeons. Use weathered stonework, moss, roots, old timber, worn metal, and subtle signs of history.

### Tactical map guidance
- Use a clear top-down or near-top-down camera as required by gameplay.
- Prioritize navigability and readable combat spaces.
- Separate walkable surfaces, obstacles, cover, and interactable objects visually.
- Avoid excessive texture noise beneath units and tactical indicators.
- Keep important gameplay spaces clear of decorative clutter.

### Narrative background guidance
- Landscape composition is preferred for story and prologue art.
- Establish a clear focal point and atmospheric depth.
- Keep areas reserved for text relatively calm and low-detail.

## 8. UI Visual Language

**The approved UI v1 layout and navigation flow must remain unchanged during visual refinement.**

Approved flow:

`Race → Class → Ability Score → Identity (portrait + gender + name) → Summary`

### UI principles
- Dark emerald surfaces with restrained antique-gold accents.
- Clear hierarchy between title, body text, selected item, and navigation.
- Consistent spacing, border weight, corner treatment, and button states.
- Decorative details support the interface rather than compete with it.
- Readability and touch usability take priority over ornament.

### Background and cracks
- Cracks belong to the background layer only.
- Cracks must never cover or visually cross text, buttons, cards, portraits, or other layout elements.
- Keep cracks subtle and preferably concentrated near screen edges.
- Use transparent PNG artwork for crack overlays.
- Keep the crack layer non-interactive (`mouse_filter = Ignore` in Godot).
- If cracks reduce readability, lower their opacity or remove them from that area.

### UI artwork constraints
- Do not generate text, labels, buttons, or logos inside background artwork.
- Keep decorative assets separable from UI controls.
- Avoid bright highlights directly behind text.
- Do not alter the approved UI v1 structure without explicit approval.

## 9. AI Art Generation Workflow

Use a repeatable process rather than writing a completely new style prompt for every image.

### Step 1 — Create the master reference
Generate several candidate images using the master prompt. Select one image that best represents painterly rendering, color grading, lighting, material detail, and fantasy atmosphere.

Save the approved image as:

`assets/art/references/master_style.png`

Do not use an unreviewed image as the master reference.

### Step 2 — Use the master reference
Where the chosen generator supports it, use the master image as a Style Reference for new batches.

For recurring characters, additionally use a Character Reference, subject reference, or reference sheet feature.

### Step 3 — Generate by asset category
Work in small batches:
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
- Asset ID, filename, category, and intended use.
- Generator, model, and generation date.
- Exact prompt and reference image(s).
- License / terms checked and date checked.
- Commercial-use status and required attribution.
- Any edits or post-processing.

Do not assume free and paid tiers have identical rights. Verify the current terms of the selected service before commercial release.

## 10. Master Prompt Template

Keep the style prefix stable. Change the subject, details, and composition fields for each asset.

### Style prefix

> Semi-realistic painterly dark medieval fantasy illustration, cinematic atmospheric lighting, sophisticated fantasy RPG concept art, detailed hand-painted textures, natural anatomy, realistic material rendering, muted emerald green and earthy color palette, subtle antique gold accents, atmospheric depth, cohesive visual identity, refined painterly brushwork.

### Subject fields
- **Subject:** `[character / creature / environment / object]`
- **Details:** `[appearance, clothing, armor, materials, environment, mood]`
- **Composition:** `[portrait / full body / landscape / top-down environment]`
- **Intended use:** `[UI portrait / enemy portrait / prologue art / map / item]`

### Negative prompt

> pixel art, anime, manga, cartoon, chibi, futuristic technology, modern clothing, oversaturated colors, plastic 3D render, excessive bloom, watermark, logo, signature, random text, UI elements

The negative prompt is a starting point. Adapt it to the selected generator; different tools interpret negative prompts differently.

## 11. Godot Asset Preparation

- Keep original high-quality source artwork in a clearly named source folder.
- Export game-ready images at the size actually needed by the UI or gameplay camera.
- Use PNG when transparency is required, especially for UI decorations and cutout portraits.
- Consider WebP or another supported compressed format for opaque backgrounds when quality remains acceptable.
- Avoid unnecessarily large full-screen textures on low-end Android devices.
- Test imported assets on the target device, not only in the desktop editor.
- Keep filenames descriptive and stable; reference assets through paths or data IDs rather than duplicating artwork in scripts.

## 12. Naming Convention

Suggested format:

`category_subject_variant_version.ext`

Examples:
- `portrait_fighter_human_v01.png`
- `portrait_elf_ranger_v01.png`
- `enemy_goblin_scout_v01.png`
- `environment_eldoria_ruins_v01.webp`
- `ui_cracks_corner_set_v01.png`
- `reference_master_style_v01.png`

Use lowercase letters and underscores. Avoid names such as `final_final2.png`.

## 13. Approval and Change Control

- Semi-realistic painterly direction is approved.
- Dark emerald and antique-gold UI direction is the current baseline.
- UI v1 layout and navigation flow are approved and must not change as part of visual skin refinement.
- Cracks must remain behind all UI content.
- New visual experiments are proposals until approved.
- Changes to the core art direction require an explicit decision and an updated Bible version.

---

**Document owner:** Mythweaver project  
**Version:** 1.0  
**Date:** 23 December 2026  
**Status:** Approved baseline
