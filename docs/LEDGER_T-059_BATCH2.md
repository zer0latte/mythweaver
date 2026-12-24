# ASSET LEDGER --- T-059 Batch 2

  ----------------------------------------------------------------------------------------------------------------------------------------------
  Asset ID                                  Filename                                      Kategori /        Resolusi Generator      Tanggal
                                                                                          kegunaan                                  
  ----------------------------------------- --------------------------------------------- ----------- -------------- -------------- ------------
  `enemy_skeleton_warrior_t059_v01`         `enemy_skeleton_warrior_t059_v01.png`         Enemy          512×512 PNG ChatGPT        2026-12-25
                                                                                          token; crop                ImageGen       
                                                                                          bulat                      (model/versi   
                                                                                                                     spesifik tidak 
                                                                                                                     tersedia)      

  `portrait_ranger_human_female_t059_v01`   `portrait_ranger_human_female_t059_v01.png`   UI             512×768 PNG ChatGPT        2026-12-25
                                                                                          character                  ImageGen       
                                                                                          portrait                   (model/versi   
                                                                                                                     spesifik tidak 
                                                                                                                     tersedia)      
  ----------------------------------------------------------------------------------------------------------------------------------------------

## Prompt --- Skeleton

``` text
Graphic-novel style dark medieval fantasy illustration, firm dark ink outlines, cel shading with crisp shadow edges, rich saturated yet natural colors, forest green and antique gold accents, mild heroic proportions, believable anatomy, worn practical materials, strong directional lighting, clean readable shapes. Subject: a single undead skeleton warrior, cracked ivory skull, hollow dark eye sockets, aged bronze circlet, battered leather-and-metal shoulder armor, tattered forest-green cloak, antique-gold sun medallion, exposed ribcage, stern grim expression. Composition: centered shoulders-up enemy token, square 1:1, ample breathing room on every side for a circular crop, plain near-black green background. Intended use: enemy token. No text or watermark. Negative prompt: pixel art, anime, manga, chibi, soft painterly blending, photorealism, 3D render, neon colors, excessive bloom, modern clothing, futuristic technology, watermark, logo, signature, text, UI elements.
```

## Prompt --- Human Female Ranger

``` text
Graphic-novel style dark medieval fantasy illustration, firm dark ink outlines, cel shading with crisp shadow edges, rich saturated yet natural colors, forest green and antique gold accents, mild heroic proportions, believable anatomy, worn practical materials, strong directional lighting, clean readable shapes. For portraits: head-to-chest, three-quarter view, plain near-black green background, vertical 2:3. Subject: one human female ranger, young adult, alert confident expression, natural human ears, freckled face, long brown hair in a practical braid, forest-green hooded cloak with restrained antique-gold trim, worn brown leather ranger gear, quiver of feathered arrows visible over one shoulder, curved wooden bow visible beside her, small leaf-shaped bronze clasp. Composition: single-subject character portrait with comfortable margin around head and shoulders. Intended use: UI character portrait. No text or watermark. Negative prompt: pixel art, anime, manga, chibi, soft painterly blending, photorealism, 3D render, neon colors, excessive bloom, modern clothing, futuristic technology, watermark, logo, signature, text, UI elements.
```

## Provenance, terms, and processing

  ---------------------------------------------------------------------------------------------------------------
  Field                   Skeleton                                    Human Female Ranger
  ----------------------- ------------------------------------------- -------------------------------------------
  Style reference         `Mythweaver_Visual_Style_Bible_v2.0.md`,    `Mythweaver_Visual_Style_Bible_v2.0.md`,
                          section 10                                  section 10

  Visual reference        Approved Fighter portrait, style only       Approved Fighter portrait, style only

  License / ToS           OpenAI Terms of Use:                        OpenAI Terms of Use:
                          https://openai.com/policies/terms-of-use/   https://openai.com/policies/terms-of-use/
                          --- recheck before release                  --- recheck before release

  Commercial use          Subject to current Terms, policies, and     Subject to current Terms, policies, and
                          applicable law; no guarantee of copyright   applicable law; no guarantee of copyright
                          or exclusivity                              or exclusivity

  Attribution             No mandatory OpenAI brand attribution       No mandatory OpenAI brand attribution
                          identified; optional                        identified; optional

  Post-processing         Generated square image resized to 512×512   Single ranger extracted from a composite
                          PNG                                         generation by cropping to the ranger-only
                                                                      region, then resized to 512×768 PNG

  Notes                   Centered skull and upper torso; designed    Final file contains only the ranger;
                          with margin for circular crop               composite source excluded from deliverable
  ---------------------------------------------------------------------------------------------------------------

**Prompt record note:** The prompts above are the complete production
prompt specifications recorded for this batch, including the verbatim
Style Bible v2.0 prefix and negative prompt. ImageGen does not expose a
separate internal expanded prompt string, so hidden prompt
transformations cannot be independently audited.
