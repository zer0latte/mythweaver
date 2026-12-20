extends RefCounted

# Starter race/species data (2014-era SRD/PHB style traits).
# Racial trait effects are metadata only; implement them as separate mechanics.
const RACE_DATABASE: Dictionary = {
    "Human": {
        "traits": [
            "Versatile"
        ],
        "stat_adjustment_note": "Legacy 2014 PHB ability-score increases are configurable; use project's chosen character creation rules.",
        "movement": 6,
        "summary": "Flexible and adaptable."
    },
    "Elf": {
        "traits": [
            "Darkvision",
            "Keen Senses",
            "Fey Ancestry",
            "Trance"
        ],
        "stat_adjustment_note": "Legacy 2014 PHB ability-score increases are configurable; subtype (High/Wood/Drow) not modeled yet.",
        "movement": 6,
        "summary": "Agile folk with fey ancestry."
    },
    "Dwarf": {
        "traits": [
            "Darkvision",
            "Dwarven Resilience",
            "Dwarven Combat Training",
            "Tool Proficiency",
            "Stonecunning"
        ],
        "stat_adjustment_note": "Legacy 2014 PHB ability-score increases are configurable; Hill/Mountain subrace not modeled yet.",
        "movement": 6,
        "summary": "Resilient and sturdy."
    },
    "Halfling": {
        "traits": [
            "Lucky",
            "Brave",
            "Halfling Nimbleness"
        ],
        "stat_adjustment_note": "Legacy 2014 PHB ability-score increases are configurable; Lightfoot/Stout subrace not modeled yet.",
        "movement": 6,
        "summary": "Small, nimble and fortunate."
    },
    "Dragonborn": {
        "traits": [
            "Draconic Ancestry",
            "Breath Weapon",
            "Damage Resistance"
        ],
        "stat_adjustment_note": "Ancestry color/type must be chosen; ability-score increases configurable.",
        "movement": 6,
        "summary": "Draconic heritage with breath power."
    },
    "Gnome": {
        "traits": [
            "Darkvision",
            "Gnome Cunning"
        ],
        "stat_adjustment_note": "Legacy 2014 PHB ability-score increases are configurable; Forest/Rock subrace not modeled yet.",
        "movement": 6,
        "summary": "Small folk with clever minds."
    },
    "Half-Elf": {
        "traits": [
            "Darkvision",
            "Fey Ancestry",
            "Skill Versatility"
        ],
        "stat_adjustment_note": "Legacy 2014 PHB ability-score increases are configurable.",
        "movement": 6,
        "summary": "Blend of human adaptability and elven heritage."
    },
    "Half-Orc": {
        "traits": [
            "Darkvision",
            "Menacing",
            "Relentless Endurance",
            "Savage Attacks"
        ],
        "stat_adjustment_note": "Legacy 2014 PHB ability-score increases are configurable.",
        "movement": 6,
        "summary": "Powerful and tenacious."
    },
    "Tiefling": {
        "traits": [
            "Darkvision",
            "Hellish Resistance",
            "Infernal Legacy"
        ],
        "stat_adjustment_note": "Legacy 2014 PHB ability-score increases are configurable.",
        "movement": 6,
        "summary": "Infernal heritage and innate magic."
    }
}
