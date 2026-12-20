extends RefCounted

# Mythweaver class data baseline (D&D 5e 2014 / SRD 5.1 reference).
# Descriptions are summarized. Adapt balance to Mythweaver's own rules.
const CLASS_DATABASE: Dictionary = {
    "Barbarian": {
        "hit_die": 12,
        "primary_abilities": [
            "Strength"
        ],
        "saving_throws": [
            "Strength",
            "Constitution"
        ],
        "armor": [
            "Light",
            "Medium",
            "Shield"
        ],
        "weapons": [
            "Simple",
            "Martial"
        ],
        "level_1_features": [
            "Rage",
            "Unarmored Defense"
        ],
        "spellcasting": false
    },
    "Bard": {
        "hit_die": 8,
        "primary_abilities": [
            "Charisma"
        ],
        "saving_throws": [
            "Dexterity",
            "Charisma"
        ],
        "armor": [
            "Light"
        ],
        "weapons": [
            "Simple",
            "Hand Crossbow",
            "Longsword",
            "Rapier",
            "Shortsword"
        ],
        "level_1_features": [
            "Spellcasting",
            "Bardic Inspiration"
        ],
        "spellcasting": true
    },
    "Cleric": {
        "hit_die": 8,
        "primary_abilities": [
            "Wisdom"
        ],
        "saving_throws": [
            "Wisdom",
            "Charisma"
        ],
        "armor": [
            "Light",
            "Medium",
            "Shield"
        ],
        "weapons": [
            "Simple"
        ],
        "level_1_features": [
            "Spellcasting",
            "Divine Domain"
        ],
        "spellcasting": true
    },
    "Druid": {
        "hit_die": 8,
        "primary_abilities": [
            "Wisdom"
        ],
        "saving_throws": [
            "Intelligence",
            "Wisdom"
        ],
        "armor": [
            "Light",
            "Medium (nonmetal)",
            "Shield (nonmetal)"
        ],
        "weapons": [
            "Club",
            "Dagger",
            "Dart",
            "Javelin",
            "Mace",
            "Quarterstaff",
            "Scimitar",
            "Sickle",
            "Sling",
            "Spear"
        ],
        "level_1_features": [
            "Druidic",
            "Spellcasting"
        ],
        "spellcasting": true
    },
    "Fighter": {
        "hit_die": 10,
        "primary_abilities": [
            "Strength",
            "Dexterity"
        ],
        "saving_throws": [
            "Strength",
            "Constitution"
        ],
        "armor": [
            "All",
            "Shield"
        ],
        "weapons": [
            "Simple",
            "Martial"
        ],
        "level_1_features": [
            "Fighting Style",
            "Second Wind"
        ],
        "spellcasting": false
    },
    "Monk": {
        "hit_die": 8,
        "primary_abilities": [
            "Dexterity",
            "Wisdom"
        ],
        "saving_throws": [
            "Strength",
            "Dexterity"
        ],
        "armor": [
            "None"
        ],
        "weapons": [
            "Simple",
            "Shortsword"
        ],
        "level_1_features": [
            "Unarmored Defense",
            "Martial Arts"
        ],
        "spellcasting": false
    },
    "Paladin": {
        "hit_die": 10,
        "primary_abilities": [
            "Strength",
            "Charisma"
        ],
        "saving_throws": [
            "Wisdom",
            "Charisma"
        ],
        "armor": [
            "All",
            "Shield"
        ],
        "weapons": [
            "Simple",
            "Martial"
        ],
        "level_1_features": [
            "Divine Sense",
            "Lay on Hands"
        ],
        "spellcasting": false
    },
    "Ranger": {
        "hit_die": 10,
        "primary_abilities": [
            "Dexterity",
            "Wisdom"
        ],
        "saving_throws": [
            "Strength",
            "Dexterity"
        ],
        "armor": [
            "Light",
            "Medium",
            "Shield"
        ],
        "weapons": [
            "Simple",
            "Martial"
        ],
        "level_1_features": [
            "Favored Enemy",
            "Natural Explorer"
        ],
        "spellcasting": false
    },
    "Rogue": {
        "hit_die": 8,
        "primary_abilities": [
            "Dexterity"
        ],
        "saving_throws": [
            "Dexterity",
            "Intelligence"
        ],
        "armor": [
            "Light"
        ],
        "weapons": [
            "Simple",
            "Hand Crossbow",
            "Longsword",
            "Rapier",
            "Shortsword"
        ],
        "level_1_features": [
            "Expertise",
            "Sneak Attack",
            "Thieves' Cant"
        ],
        "spellcasting": false
    },
    "Sorcerer": {
        "hit_die": 6,
        "primary_abilities": [
            "Charisma"
        ],
        "saving_throws": [
            "Constitution",
            "Charisma"
        ],
        "armor": [
            "None"
        ],
        "weapons": [
            "Dagger",
            "Dart",
            "Sling",
            "Quarterstaff",
            "Light Crossbow"
        ],
        "level_1_features": [
            "Spellcasting",
            "Sorcerous Origin"
        ],
        "spellcasting": true
    },
    "Warlock": {
        "hit_die": 8,
        "primary_abilities": [
            "Charisma"
        ],
        "saving_throws": [
            "Wisdom",
            "Charisma"
        ],
        "armor": [
            "Light"
        ],
        "weapons": [
            "Simple"
        ],
        "level_1_features": [
            "Otherworldly Patron",
            "Pact Magic"
        ],
        "spellcasting": true
    },
    "Wizard": {
        "hit_die": 6,
        "primary_abilities": [
            "Intelligence"
        ],
        "saving_throws": [
            "Intelligence",
            "Wisdom"
        ],
        "armor": [
            "None"
        ],
        "weapons": [
            "Dagger",
            "Dart",
            "Sling",
            "Quarterstaff",
            "Light Crossbow"
        ],
        "level_1_features": [
            "Spellcasting",
            "Arcane Recovery"
        ],
        "spellcasting": true
    }
}
