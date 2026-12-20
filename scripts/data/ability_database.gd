extends RefCounted

# Prototype list of level-1 class features. Summaries are paraphrased.
# action_type categories: action, bonus_action, passive, passive_trigger, rest_feature.
# These records are metadata; actual effect scripts and resource logic are separate.
const ABILITY_DATABASE: Dictionary = {
    "Barbarian": [
        {
            "id": "rage",
            "name": "Rage",
            "action_type": "bonus_action",
            "resource": "rage_uses",
            "level": 1,
            "summary": "Enter a battle fury; apply Mythweaver's rage bonuses and restrictions."
        }
    ],
    "Bard": [
        {
            "id": "bardic_inspiration",
            "name": "Bardic Inspiration",
            "action_type": "bonus_action",
            "resource": "bardic_inspiration_uses",
            "level": 1,
            "summary": "Grant an ally an inspiration die for a qualifying roll."
        },
        {
            "id": "spellcasting",
            "name": "Spellcasting",
            "action_type": "action",
            "resource": "spell_slots",
            "level": 1,
            "summary": "Cast a known or prepared bard spell."
        }
    ],
    "Cleric": [
        {
            "id": "spellcasting",
            "name": "Spellcasting",
            "action_type": "action",
            "resource": "spell_slots",
            "level": 1,
            "summary": "Cast a prepared cleric spell."
        },
        {
            "id": "divine_domain",
            "name": "Divine Domain",
            "action_type": "passive",
            "resource": "none",
            "level": 1,
            "summary": "Domain choice grants additional rules; domain content is not populated yet."
        }
    ],
    "Druid": [
        {
            "id": "spellcasting",
            "name": "Spellcasting",
            "action_type": "action",
            "resource": "spell_slots",
            "level": 1,
            "summary": "Cast a prepared druid spell."
        },
        {
            "id": "druidic",
            "name": "Druidic",
            "action_type": "passive",
            "resource": "none",
            "level": 1,
            "summary": "Secret language feature; represented as passive."
        }
    ],
    "Fighter": [
        {
            "id": "second_wind",
            "name": "Second Wind",
            "action_type": "bonus_action",
            "resource": "second_wind_uses",
            "level": 1,
            "summary": "Recover HP using a class feature; rest refresh required."
        },
        {
            "id": "fighting_style",
            "name": "Fighting Style",
            "action_type": "passive",
            "resource": "none",
            "level": 1,
            "summary": "Style choice grants a passive combat modifier."
        }
    ],
    "Monk": [
        {
            "id": "martial_arts",
            "name": "Martial Arts",
            "action_type": "passive",
            "resource": "none",
            "level": 1,
            "summary": "Unarmed/monk weapon combat benefits; rules engine implementation pending."
        },
        {
            "id": "unarmored_defense",
            "name": "Unarmored Defense",
            "action_type": "passive",
            "resource": "none",
            "level": 1,
            "summary": "AC calculation feature when unarmored."
        }
    ],
    "Paladin": [
        {
            "id": "divine_sense",
            "name": "Divine Sense",
            "action_type": "action",
            "resource": "divine_sense_uses",
            "level": 1,
            "summary": "Detect specified supernatural presence; exploration effect not implemented."
        },
        {
            "id": "lay_on_hands",
            "name": "Lay on Hands",
            "action_type": "action",
            "resource": "lay_on_hands_pool",
            "level": 1,
            "summary": "Heal a creature using a limited healing pool."
        }
    ],
    "Ranger": [
        {
            "id": "favored_enemy",
            "name": "Favored Enemy",
            "action_type": "passive",
            "resource": "none",
            "level": 1,
            "summary": "Chosen enemy knowledge/tracking benefit; passive/exploration."
        },
        {
            "id": "natural_explorer",
            "name": "Natural Explorer",
            "action_type": "passive",
            "resource": "none",
            "level": 1,
            "summary": "Terrain exploration benefit; passive/exploration."
        }
    ],
    "Rogue": [
        {
            "id": "sneak_attack",
            "name": "Sneak Attack",
            "action_type": "passive_trigger",
            "resource": "none",
            "level": 1,
            "summary": "Extra damage when qualifying attack conditions are met."
        },
        {
            "id": "expertise",
            "name": "Expertise",
            "action_type": "passive",
            "resource": "none",
            "level": 1,
            "summary": "Choose skill/tool proficiencies for enhanced bonus."
        },
        {
            "id": "thieves_cant",
            "name": "Thieves' Cant",
            "action_type": "passive",
            "resource": "none",
            "level": 1,
            "summary": "Secret communication feature."
        }
    ],
    "Sorcerer": [
        {
            "id": "spellcasting",
            "name": "Spellcasting",
            "action_type": "action",
            "resource": "spell_slots",
            "level": 1,
            "summary": "Cast a known sorcerer spell."
        },
        {
            "id": "sorcerous_origin",
            "name": "Sorcerous Origin",
            "action_type": "passive",
            "resource": "none",
            "level": 1,
            "summary": "Origin choice; subclass-specific rules not populated yet."
        }
    ],
    "Warlock": [
        {
            "id": "pact_magic",
            "name": "Pact Magic",
            "action_type": "action",
            "resource": "spell_slots",
            "level": 1,
            "summary": "Cast a known warlock spell using pact slot rules."
        },
        {
            "id": "otherworldly_patron",
            "name": "Otherworldly Patron",
            "action_type": "passive",
            "resource": "none",
            "level": 1,
            "summary": "Patron choice grants subclass rules; details not populated."
        }
    ],
    "Wizard": [
        {
            "id": "spellcasting",
            "name": "Spellcasting",
            "action_type": "action",
            "resource": "spell_slots",
            "level": 1,
            "summary": "Cast a prepared wizard spell."
        },
        {
            "id": "arcane_recovery",
            "name": "Arcane Recovery",
            "action_type": "rest_feature",
            "resource": "arcane_recovery_uses",
            "level": 1,
            "summary": "Recover some spell slots during a qualifying rest."
        }
    ]
}
