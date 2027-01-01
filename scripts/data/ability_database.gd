extends RefCounted

# Fitur class level 1-5 SRD 5.1 (CC-BY-4.0, lihat docs/SRD_ATTRIBUTION.txt), termasuk
# subclass SRD (kunci "subclass"). summary = parafrase aturan SRD, belum tentu
# semua efeknya sudah jalan di game. Level 6+ menyusul.
# action_type: action, bonus_action, free_action, passive, passive_trigger, rest_feature.
# Larik angka: indeks = level class - 1 (level 1-5; batasi indeks saat membaca).
# Kunci angka bersifat opsional: baca dengan .get().
const ABILITY_DATABASE: Dictionary = {
	"Barbarian": [
		{
			"id": "rage",
			"name": "Rage",
			"action_type": "bonus_action",
			"resource": "rage_uses",
			"level": 1,
			"summary": "Fight with fury: extra melee damage, resistance to physical damage, and advantage on Strength checks and saves. Ends early if you neither attack nor take damage.",
			"uses_per_long_rest": [2, 2, 3, 3, 3],
			"damage_bonus": [2, 2, 2, 2, 2],
			"duration_rounds": 10
		},
		{
			"id": "unarmored_defense",
			"name": "Unarmored Defense",
			"action_type": "passive",
			"resource": "none",
			"level": 1,
			"summary": "Without armor, your AC is 10 + Dexterity + Constitution. A shield still works."
		},
		{
			"id": "reckless_attack",
			"name": "Reckless Attack",
			"action_type": "free_action",
			"resource": "none",
			"level": 2,
			"summary": "Attack with advantage using Strength this turn, but attacks against you also have advantage until your next turn."
		},
		{
			"id": "danger_sense",
			"name": "Danger Sense",
			"action_type": "passive",
			"resource": "none",
			"level": 2,
			"summary": "Advantage on Dexterity saves against effects you can see."
		},
		{
			"id": "primal_path",
			"name": "Primal Path",
			"action_type": "passive",
			"resource": "none",
			"level": 3,
			"summary": "Choose a path that shapes your rage. SRD offers the Berserker."
		},
		{
			"id": "frenzy",
			"name": "Frenzy",
			"action_type": "bonus_action",
			"resource": "none",
			"level": 3,
			"summary": "While raging you may frenzy: one melee attack as a bonus action on later turns. You gain a level of exhaustion when the rage ends.",
			"subclass": "berserker"
		},
		{
			"id": "ability_score_improvement",
			"name": "Ability Score Improvement",
			"action_type": "passive",
			"resource": "none",
			"level": 4,
			"summary": "Raise one ability score by 2, or two scores by 1 each (maximum 20).",
			"points": 2,
			"max_score": 20
		},
		{
			"id": "extra_attack",
			"name": "Extra Attack",
			"action_type": "passive",
			"resource": "none",
			"level": 5,
			"summary": "Attack twice when you take the Attack action.",
			"attacks": 2
		},
		{
			"id": "fast_movement",
			"name": "Fast Movement",
			"action_type": "passive",
			"resource": "none",
			"level": 5,
			"summary": "Move 10 ft farther without heavy armor.",
			"speed_bonus_tiles": 2
		}
	],
	"Bard": [
		{
			"id": "spellcasting",
			"name": "Spellcasting",
			"action_type": "action",
			"resource": "spell_slots",
			"level": 1,
			"summary": "Cast spells using spell slots. Cantrips are free."
		},
		{
			"id": "bardic_inspiration",
			"name": "Bardic Inspiration",
			"action_type": "bonus_action",
			"resource": "bardic_inspiration_uses",
			"level": 1,
			"summary": "Give an ally within 60 ft a d6 to add to one attack, check, or save. Uses equal your Charisma modifier (at least 1) per long rest.",
			"die": "1d6",
			"die_by_level": ["1d6", "1d6", "1d6", "1d6", "1d8"]
		},
		{
			"id": "jack_of_all_trades",
			"name": "Jack of All Trades",
			"action_type": "passive",
			"resource": "none",
			"level": 2,
			"summary": "Add half your proficiency bonus to checks you are not proficient in."
		},
		{
			"id": "song_of_rest",
			"name": "Song of Rest",
			"action_type": "rest_feature",
			"resource": "none",
			"level": 2,
			"summary": "Allies who spend Hit Dice on a short rest recover an extra 1d6 HP."
		},
		{
			"id": "bard_college",
			"name": "Bard College",
			"action_type": "passive",
			"resource": "none",
			"level": 3,
			"summary": "Choose a college that grants extra features. SRD offers the College of Lore."
		},
		{
			"id": "expertise",
			"name": "Expertise",
			"action_type": "passive",
			"resource": "none",
			"level": 3,
			"summary": "Double your proficiency bonus for two chosen skills."
		},
		{
			"id": "bonus_proficiencies",
			"name": "Bonus Proficiencies",
			"action_type": "passive",
			"resource": "none",
			"level": 3,
			"summary": "Gain proficiency in three skills.",
			"subclass": "lore"
		},
		{
			"id": "cutting_words",
			"name": "Cutting Words",
			"action_type": "reaction",
			"resource": "bardic_inspiration_uses",
			"level": 3,
			"summary": "Spend Bardic Inspiration to subtract the die from a creature's attack, check, or damage roll within 60 ft.",
			"subclass": "lore"
		},
		{
			"id": "ability_score_improvement",
			"name": "Ability Score Improvement",
			"action_type": "passive",
			"resource": "none",
			"level": 4,
			"summary": "Raise one ability score by 2, or two scores by 1 each (maximum 20).",
			"points": 2,
			"max_score": 20
		},
		{
			"id": "font_of_inspiration",
			"name": "Font of Inspiration",
			"action_type": "passive",
			"resource": "bardic_inspiration_uses",
			"level": 5,
			"summary": "Bardic Inspiration uses also return after a short rest."
		}
	],
	"Cleric": [
		{
			"id": "spellcasting",
			"name": "Spellcasting",
			"action_type": "action",
			"resource": "spell_slots",
			"level": 1,
			"summary": "Cast spells using spell slots. Cantrips are free."
		},
		{
			"id": "divine_domain",
			"name": "Divine Domain",
			"action_type": "passive",
			"resource": "none",
			"level": 1,
			"summary": "Choose a domain that grants extra features. SRD offers the Life domain."
		},
		{
			"id": "disciple_of_life",
			"name": "Disciple of Life",
			"action_type": "passive_trigger",
			"resource": "none",
			"level": 1,
			"summary": "Your healing spells of level 1 or higher restore 2 + spell level extra HP.",
			"subclass": "life"
		},
		{
			"id": "channel_divinity",
			"name": "Channel Divinity: Turn Undead",
			"action_type": "action",
			"resource": "channel_divinity_uses",
			"level": 2,
			"summary": "Undead within 30 ft that fail a Wisdom save flee for 1 minute or until damaged. Once per short rest.",
			"uses_per_short_rest": 1
		},
		{
			"id": "preserve_life",
			"name": "Channel Divinity: Preserve Life",
			"action_type": "action",
			"resource": "channel_divinity_uses",
			"level": 2,
			"summary": "Split healing equal to 5 x cleric level among creatures within 30 ft, up to half their max HP. Shares the Channel Divinity use.",
			"subclass": "life"
		},
		{
			"id": "bonus_proficiency",
			"name": "Bonus Proficiency",
			"action_type": "passive",
			"resource": "none",
			"level": 1,
			"summary": "You can wear heavy armor.",
			"subclass": "life"
		},
		{
			"id": "domain_spells",
			"name": "Domain Spells",
			"action_type": "passive",
			"resource": "none",
			"level": 1,
			"summary": "Life domain spells are always prepared and do not count against your limit.",
			"subclass": "life",
			"spells_by_level": {"1": ["bless", "cure_wounds"], "3": ["lesser_restoration", "spiritual_weapon"], "5": ["beacon_of_hope", "revivify"]}
		},
		{
			"id": "ability_score_improvement",
			"name": "Ability Score Improvement",
			"action_type": "passive",
			"resource": "none",
			"level": 4,
			"summary": "Raise one ability score by 2, or two scores by 1 each (maximum 20).",
			"points": 2,
			"max_score": 20
		},
		{
			"id": "destroy_undead",
			"name": "Destroy Undead",
			"action_type": "passive_trigger",
			"resource": "none",
			"level": 5,
			"summary": "Weak undead (CR 1/2 or lower) that fail against Turn Undead are destroyed.",
			"max_cr": "1/2"
		}
	],
	"Druid": [
		{
			"id": "druidic",
			"name": "Druidic",
			"action_type": "passive",
			"resource": "none",
			"level": 1,
			"summary": "You know the secret language of druids."
		},
		{
			"id": "spellcasting",
			"name": "Spellcasting",
			"action_type": "action",
			"resource": "spell_slots",
			"level": 1,
			"summary": "Cast spells using spell slots. Cantrips are free."
		},
		{
			"id": "wild_shape",
			"name": "Wild Shape",
			"action_type": "action",
			"resource": "wild_shape_uses",
			"level": 2,
			"summary": "Turn into a beast you have seen (CR 1/4 or lower, no flying or swimming). Twice per short rest.",
			"uses_per_short_rest": 2,
			"max_cr_by_level": ["", "1/4", "1/4", "1/2", "1/2"]
		},
		{
			"id": "druid_circle",
			"name": "Druid Circle",
			"action_type": "passive",
			"resource": "none",
			"level": 2,
			"summary": "Choose a circle that grants extra features. SRD offers the Circle of the Land."
		},
		{
			"id": "bonus_cantrip",
			"name": "Bonus Cantrip",
			"action_type": "passive",
			"resource": "none",
			"level": 2,
			"summary": "Learn one extra druid cantrip.",
			"subclass": "land"
		},
		{
			"id": "natural_recovery",
			"name": "Natural Recovery",
			"action_type": "rest_feature",
			"resource": "natural_recovery_uses",
			"level": 2,
			"summary": "On a short rest, recover spell slots with total levels up to half your druid level (rounded up). Once per long rest.",
			"subclass": "land"
		},
		{
			"id": "circle_spells",
			"name": "Circle Spells",
			"action_type": "passive",
			"resource": "none",
			"level": 3,
			"summary": "Your chosen land grants extra spells that are always prepared.",
			"subclass": "land"
		},
		{
			"id": "ability_score_improvement",
			"name": "Ability Score Improvement",
			"action_type": "passive",
			"resource": "none",
			"level": 4,
			"summary": "Raise one ability score by 2, or two scores by 1 each (maximum 20).",
			"points": 2,
			"max_score": 20
		}
	],
	"Fighter": [
		{
			"id": "fighting_style",
			"name": "Fighting Style",
			"action_type": "passive",
			"resource": "none",
			"level": 1,
			"summary": "Choose one combat style for a permanent bonus.",
			"options": ["Archery", "Defense", "Dueling", "Great Weapon Fighting", "Protection", "Two-Weapon Fighting"]
		},
		{
			"id": "second_wind",
			"name": "Second Wind",
			"action_type": "bonus_action",
			"resource": "second_wind_uses",
			"level": 1,
			"summary": "Recover some of your own HP. Recharges after a short or long rest.",
			"heal_dice": "1d10",
			"add_class_level": true,
			"uses_per_short_rest": 1
		},
		{
			"id": "action_surge",
			"name": "Action Surge",
			"action_type": "free_action",
			"resource": "action_surge_uses",
			"level": 2,
			"summary": "Take one extra action on your turn. Once per short rest.",
			"uses_per_short_rest": 1
		},
		{
			"id": "martial_archetype",
			"name": "Martial Archetype",
			"action_type": "passive",
			"resource": "none",
			"level": 3,
			"summary": "Choose a fighting archetype. SRD offers the Champion."
		},
		{
			"id": "improved_critical",
			"name": "Improved Critical",
			"action_type": "passive",
			"resource": "none",
			"level": 3,
			"summary": "Weapon attacks score a critical hit on a roll of 19 or 20.",
			"subclass": "champion",
			"critical_min": 19
		},
		{
			"id": "ability_score_improvement",
			"name": "Ability Score Improvement",
			"action_type": "passive",
			"resource": "none",
			"level": 4,
			"summary": "Raise one ability score by 2, or two scores by 1 each (maximum 20).",
			"points": 2,
			"max_score": 20
		},
		{
			"id": "extra_attack",
			"name": "Extra Attack",
			"action_type": "passive",
			"resource": "none",
			"level": 5,
			"summary": "Attack twice when you take the Attack action.",
			"attacks": 2
		}
	],
	"Monk": [
		{
			"id": "unarmored_defense",
			"name": "Unarmored Defense",
			"action_type": "passive",
			"resource": "none",
			"level": 1,
			"summary": "Without armor or shield, your AC is 10 + Dexterity + Wisdom."
		},
		{
			"id": "martial_arts",
			"name": "Martial Arts",
			"action_type": "passive",
			"resource": "none",
			"level": 1,
			"summary": "Without armor or shield, use Dexterity with unarmed strikes and monk weapons. After attacking with them, make one unarmed strike as a bonus action.",
			"damage_die": "1d4",
			"damage_die_by_level": ["1d4", "1d4", "1d4", "1d4", "1d6"]
		},
		{
			"id": "ki",
			"name": "Ki",
			"action_type": "passive",
			"resource": "ki_points",
			"level": 2,
			"summary": "Spend ki points on special moves. Points return after a short or long rest.",
			"points": 2,
			"points_by_level": [0, 2, 3, 4, 5]
		},
		{
			"id": "flurry_of_blows",
			"name": "Flurry of Blows",
			"action_type": "bonus_action",
			"resource": "ki_points",
			"level": 2,
			"summary": "Spend 1 ki after attacking to make two unarmed strikes.",
			"cost": 1
		},
		{
			"id": "patient_defense",
			"name": "Patient Defense",
			"action_type": "bonus_action",
			"resource": "ki_points",
			"level": 2,
			"summary": "Spend 1 ki to Dodge as a bonus action.",
			"cost": 1
		},
		{
			"id": "step_of_the_wind",
			"name": "Step of the Wind",
			"action_type": "bonus_action",
			"resource": "ki_points",
			"level": 2,
			"summary": "Spend 1 ki to Dash or Disengage as a bonus action. Jump distance doubles this turn.",
			"cost": 1
		},
		{
			"id": "unarmored_movement",
			"name": "Unarmored Movement",
			"action_type": "passive",
			"resource": "none",
			"level": 2,
			"summary": "Move 10 ft farther without armor or shield.",
			"speed_bonus_tiles": 2
		},
		{
			"id": "monastic_tradition",
			"name": "Monastic Tradition",
			"action_type": "passive",
			"resource": "none",
			"level": 3,
			"summary": "Choose a tradition. SRD offers the Way of the Open Hand."
		},
		{
			"id": "deflect_missiles",
			"name": "Deflect Missiles",
			"action_type": "reaction",
			"resource": "ki_points",
			"level": 3,
			"summary": "Reduce ranged weapon damage by 1d10 + Dexterity + monk level. If reduced to 0, spend 1 ki to throw it back.",
			"reduce_dice": "1d10",
			"cost": 1
		},
		{
			"id": "open_hand_technique",
			"name": "Open Hand Technique",
			"action_type": "passive_trigger",
			"resource": "none",
			"level": 3,
			"summary": "Flurry of Blows hits can knock the target prone, push it, or stop its reactions.",
			"subclass": "open_hand"
		},
		{
			"id": "ability_score_improvement",
			"name": "Ability Score Improvement",
			"action_type": "passive",
			"resource": "none",
			"level": 4,
			"summary": "Raise one ability score by 2, or two scores by 1 each (maximum 20).",
			"points": 2,
			"max_score": 20
		},
		{
			"id": "slow_fall",
			"name": "Slow Fall",
			"action_type": "reaction",
			"resource": "none",
			"level": 4,
			"summary": "Reduce falling damage by 5 x monk level.",
			"reduction_per_level": 5
		},
		{
			"id": "extra_attack",
			"name": "Extra Attack",
			"action_type": "passive",
			"resource": "none",
			"level": 5,
			"summary": "Attack twice when you take the Attack action.",
			"attacks": 2
		},
		{
			"id": "stunning_strike",
			"name": "Stunning Strike",
			"action_type": "passive_trigger",
			"resource": "ki_points",
			"level": 5,
			"summary": "On a melee weapon hit, spend 1 ki. The target must pass a Constitution save or be stunned until the end of your next turn.",
			"cost": 1,
			"save_ability": "con",
			"condition": "stunned"
		}
	],
	"Paladin": [
		{
			"id": "divine_sense",
			"name": "Divine Sense",
			"action_type": "action",
			"resource": "divine_sense_uses",
			"level": 1,
			"summary": "Sense celestials, fiends, and undead within 60 ft. Uses: 1 + Charisma modifier per long rest."
		},
		{
			"id": "lay_on_hands",
			"name": "Lay on Hands",
			"action_type": "action",
			"resource": "lay_on_hands_pool",
			"level": 1,
			"summary": "Heal by touch from a pool of 5 x paladin level HP. Refills on a long rest.",
			"pool_per_level": 5
		},
		{
			"id": "fighting_style",
			"name": "Fighting Style",
			"action_type": "passive",
			"resource": "none",
			"level": 2,
			"summary": "Choose one combat style for a permanent bonus.",
			"options": ["Defense", "Dueling", "Great Weapon Fighting", "Protection"]
		},
		{
			"id": "spellcasting",
			"name": "Spellcasting",
			"action_type": "action",
			"resource": "spell_slots",
			"level": 2,
			"summary": "Cast spells using spell slots. Cantrips are free."
		},
		{
			"id": "divine_smite",
			"name": "Divine Smite",
			"action_type": "passive_trigger",
			"resource": "spell_slots",
			"level": 2,
			"summary": "On a melee weapon hit, spend a spell slot for extra radiant damage. Stronger against undead and fiends.",
			"damage_dice": "2d8",
			"damage_type": "Radiant",
			"bonus_dice_vs_undead_fiend": "1d8"
		},
		{
			"id": "divine_health",
			"name": "Divine Health",
			"action_type": "passive",
			"resource": "none",
			"level": 3,
			"summary": "You are immune to disease."
		},
		{
			"id": "sacred_oath",
			"name": "Sacred Oath",
			"action_type": "passive",
			"resource": "none",
			"level": 3,
			"summary": "Swear an oath that grants extra features. SRD offers the Oath of Devotion."
		},
		{
			"id": "oath_spells",
			"name": "Oath Spells",
			"action_type": "passive",
			"resource": "none",
			"level": 3,
			"summary": "Oath spells are always prepared.",
			"subclass": "devotion",
			"spells_by_level": {"3": ["protection_from_evil_and_good", "sanctuary"], "5": ["lesser_restoration", "zone_of_truth"]}
		},
		{
			"id": "sacred_weapon",
			"name": "Channel Divinity: Sacred Weapon",
			"action_type": "action",
			"resource": "channel_divinity_uses",
			"level": 3,
			"summary": "For 1 minute, add your Charisma modifier (at least +1) to attack rolls with one weapon. Once per short rest.",
			"subclass": "devotion",
			"uses_per_short_rest": 1
		},
		{
			"id": "turn_the_unholy",
			"name": "Channel Divinity: Turn the Unholy",
			"action_type": "action",
			"resource": "channel_divinity_uses",
			"level": 3,
			"summary": "Fiends and undead within 30 ft that fail a Wisdom save flee for 1 minute or until damaged. Shares the Channel Divinity use.",
			"subclass": "devotion"
		},
		{
			"id": "ability_score_improvement",
			"name": "Ability Score Improvement",
			"action_type": "passive",
			"resource": "none",
			"level": 4,
			"summary": "Raise one ability score by 2, or two scores by 1 each (maximum 20).",
			"points": 2,
			"max_score": 20
		},
		{
			"id": "extra_attack",
			"name": "Extra Attack",
			"action_type": "passive",
			"resource": "none",
			"level": 5,
			"summary": "Attack twice when you take the Attack action.",
			"attacks": 2
		}
	],
	"Ranger": [
		{
			"id": "favored_enemy",
			"name": "Favored Enemy",
			"action_type": "passive",
			"resource": "none",
			"level": 1,
			"summary": "Choose a creature type. You are better at tracking and recalling facts about it."
		},
		{
			"id": "natural_explorer",
			"name": "Natural Explorer",
			"action_type": "passive",
			"resource": "none",
			"level": 1,
			"summary": "Choose a terrain where you travel, forage, and track with ease."
		},
		{
			"id": "fighting_style",
			"name": "Fighting Style",
			"action_type": "passive",
			"resource": "none",
			"level": 2,
			"summary": "Choose one combat style for a permanent bonus.",
			"options": ["Archery", "Defense", "Dueling", "Two-Weapon Fighting"]
		},
		{
			"id": "spellcasting",
			"name": "Spellcasting",
			"action_type": "action",
			"resource": "spell_slots",
			"level": 2,
			"summary": "Cast spells using spell slots. Cantrips are free."
		},
		{
			"id": "ranger_archetype",
			"name": "Ranger Archetype",
			"action_type": "passive",
			"resource": "none",
			"level": 3,
			"summary": "Choose an archetype. SRD offers the Hunter."
		},
		{
			"id": "primeval_awareness",
			"name": "Primeval Awareness",
			"action_type": "action",
			"resource": "spell_slots",
			"level": 3,
			"summary": "Spend a spell slot to sense whether certain creature types are nearby."
		},
		{
			"id": "hunters_prey",
			"name": "Hunter's Prey",
			"action_type": "passive",
			"resource": "none",
			"level": 3,
			"summary": "Choose a hunting technique against foes.",
			"subclass": "hunter",
			"options": ["Colossus Slayer", "Giant Killer", "Horde Breaker"],
			"colossus_slayer_dice": "1d8"
		},
		{
			"id": "ability_score_improvement",
			"name": "Ability Score Improvement",
			"action_type": "passive",
			"resource": "none",
			"level": 4,
			"summary": "Raise one ability score by 2, or two scores by 1 each (maximum 20).",
			"points": 2,
			"max_score": 20
		},
		{
			"id": "extra_attack",
			"name": "Extra Attack",
			"action_type": "passive",
			"resource": "none",
			"level": 5,
			"summary": "Attack twice when you take the Attack action.",
			"attacks": 2
		}
	],
	"Rogue": [
		{
			"id": "expertise",
			"name": "Expertise",
			"action_type": "passive",
			"resource": "none",
			"level": 1,
			"summary": "Double your proficiency bonus for two chosen proficiencies."
		},
		{
			"id": "sneak_attack",
			"name": "Sneak Attack",
			"action_type": "passive_trigger",
			"resource": "none",
			"level": 1,
			"summary": "Once per turn, deal extra damage with a finesse or ranged weapon if you have advantage, or an ally is next to the target and you have no disadvantage.",
			"damage_dice": ["1d6", "1d6", "2d6", "2d6", "3d6"]
		},
		{
			"id": "thieves_cant",
			"name": "Thieves' Cant",
			"action_type": "passive",
			"resource": "none",
			"level": 1,
			"summary": "You know the secret signs and slang of thieves."
		},
		{
			"id": "cunning_action",
			"name": "Cunning Action",
			"action_type": "bonus_action",
			"resource": "none",
			"level": 2,
			"summary": "Dash, Disengage, or Hide as a bonus action."
		},
		{
			"id": "roguish_archetype",
			"name": "Roguish Archetype",
			"action_type": "passive",
			"resource": "none",
			"level": 3,
			"summary": "Choose an archetype. SRD offers the Thief."
		},
		{
			"id": "fast_hands",
			"name": "Fast Hands",
			"action_type": "bonus_action",
			"resource": "none",
			"level": 3,
			"summary": "Use Cunning Action to pick pockets, disarm traps, open locks, or use an object.",
			"subclass": "thief"
		},
		{
			"id": "second_story_work",
			"name": "Second-Story Work",
			"action_type": "passive",
			"resource": "none",
			"level": 3,
			"summary": "Climb without extra movement cost and jump farther when running.",
			"subclass": "thief"
		},
		{
			"id": "ability_score_improvement",
			"name": "Ability Score Improvement",
			"action_type": "passive",
			"resource": "none",
			"level": 4,
			"summary": "Raise one ability score by 2, or two scores by 1 each (maximum 20).",
			"points": 2,
			"max_score": 20
		},
		{
			"id": "uncanny_dodge",
			"name": "Uncanny Dodge",
			"action_type": "reaction",
			"resource": "none",
			"level": 5,
			"summary": "Halve the damage of an attack from an attacker you can see."
		}
	],
	"Sorcerer": [
		{
			"id": "spellcasting",
			"name": "Spellcasting",
			"action_type": "action",
			"resource": "spell_slots",
			"level": 1,
			"summary": "Cast spells using spell slots. Cantrips are free."
		},
		{
			"id": "sorcerous_origin",
			"name": "Sorcerous Origin",
			"action_type": "passive",
			"resource": "none",
			"level": 1,
			"summary": "Choose the source of your magic. SRD offers the Draconic Bloodline."
		},
		{
			"id": "dragon_ancestor",
			"name": "Dragon Ancestor",
			"action_type": "passive",
			"resource": "none",
			"level": 1,
			"summary": "Choose a dragon type. You speak Draconic and deal better with dragons.",
			"subclass": "draconic"
		},
		{
			"id": "draconic_resilience",
			"name": "Draconic Resilience",
			"action_type": "passive",
			"resource": "none",
			"level": 1,
			"summary": "+1 max HP per sorcerer level. Without armor, your AC is 13 + Dexterity.",
			"subclass": "draconic",
			"hp_bonus_per_level": 1,
			"base_ac": 13
		},
		{
			"id": "font_of_magic",
			"name": "Font of Magic",
			"action_type": "bonus_action",
			"resource": "sorcery_points",
			"level": 2,
			"summary": "Trade sorcery points and spell slots. Points return after a long rest.",
			"points": 2,
			"points_by_level": [0, 2, 3, 4, 5]
		},
		{
			"id": "metamagic",
			"name": "Metamagic",
			"action_type": "free_action",
			"resource": "sorcery_points",
			"level": 3,
			"summary": "Spend sorcery points to alter a spell. Choose two options.",
			"count": 2,
			"options": ["Careful", "Distant", "Empowered", "Extended", "Heightened", "Quickened", "Subtle", "Twinned"]
		},
		{
			"id": "ability_score_improvement",
			"name": "Ability Score Improvement",
			"action_type": "passive",
			"resource": "none",
			"level": 4,
			"summary": "Raise one ability score by 2, or two scores by 1 each (maximum 20).",
			"points": 2,
			"max_score": 20
		}
	],
	"Warlock": [
		{
			"id": "otherworldly_patron",
			"name": "Otherworldly Patron",
			"action_type": "passive",
			"resource": "none",
			"level": 1,
			"summary": "Choose the being that grants your power. SRD offers the Fiend."
		},
		{
			"id": "dark_ones_blessing",
			"name": "Dark One's Blessing",
			"action_type": "passive_trigger",
			"resource": "none",
			"level": 1,
			"summary": "When you drop a hostile creature to 0 HP, gain temporary HP equal to Charisma modifier + warlock level.",
			"subclass": "fiend"
		},
		{
			"id": "pact_magic",
			"name": "Pact Magic",
			"action_type": "action",
			"resource": "spell_slots",
			"level": 1,
			"summary": "Cast spells using pact slots, which return after a short or long rest."
		},
		{
			"id": "eldritch_invocations",
			"name": "Eldritch Invocations",
			"action_type": "passive",
			"resource": "none",
			"level": 2,
			"summary": "Learn two invocations that add new magical abilities.",
			"count": 2,
			"count_by_level": [0, 2, 2, 2, 3]
		},
		{
			"id": "pact_boon",
			"name": "Pact Boon",
			"action_type": "passive",
			"resource": "none",
			"level": 3,
			"summary": "Your patron grants a gift: a familiar, a pact weapon, or a book of cantrips.",
			"options": ["Pact of the Chain", "Pact of the Blade", "Pact of the Tome"]
		},
		{
			"id": "ability_score_improvement",
			"name": "Ability Score Improvement",
			"action_type": "passive",
			"resource": "none",
			"level": 4,
			"summary": "Raise one ability score by 2, or two scores by 1 each (maximum 20).",
			"points": 2,
			"max_score": 20
		}
	],
	"Wizard": [
		{
			"id": "spellcasting",
			"name": "Spellcasting",
			"action_type": "action",
			"resource": "spell_slots",
			"level": 1,
			"summary": "Cast spells using spell slots. Cantrips are free."
		},
		{
			"id": "arcane_recovery",
			"name": "Arcane Recovery",
			"action_type": "rest_feature",
			"resource": "arcane_recovery_uses",
			"level": 1,
			"summary": "Once a day after a short rest, recover spell slots with total levels up to half your wizard level (rounded up)."
		},
		{
			"id": "arcane_tradition",
			"name": "Arcane Tradition",
			"action_type": "passive",
			"resource": "none",
			"level": 2,
			"summary": "Choose a school of magic. SRD offers Evocation."
		},
		{
			"id": "evocation_savant",
			"name": "Evocation Savant",
			"action_type": "passive",
			"resource": "none",
			"level": 2,
			"summary": "Copying evocation spells costs half the time and gold.",
			"subclass": "evocation"
		},
		{
			"id": "sculpt_spells",
			"name": "Sculpt Spells",
			"action_type": "passive_trigger",
			"resource": "none",
			"level": 2,
			"summary": "Allies you choose automatically succeed and take no damage from your evocation spells.",
			"subclass": "evocation"
		},
		{
			"id": "ability_score_improvement",
			"name": "Ability Score Improvement",
			"action_type": "passive",
			"resource": "none",
			"level": 4,
			"summary": "Raise one ability score by 2, or two scores by 1 each (maximum 20).",
			"points": 2,
			"max_score": 20
		}
	]
}
