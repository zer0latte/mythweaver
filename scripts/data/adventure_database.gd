extends RefCounted

# Data adventure Playtest 1 (T-074), dari docs/NASKAH_PT1.md (T-105).
# Kunci LINES = ID naskah untuk tr(); "text" = teks Inggris. speaker "" = narator.
# "lines" pada combat ditampilkan SEBELUM combat. next "" = tamat.
# Posisi musuh dan susunan encounter diatur di T-072, bukan di sini.

# Urutan = urutan kartu di layar Choose Adventure (S0b).
const ADVENTURES: Array = [
	{"id": "ashford_lantern", "title": "The Lantern of Ashford Keep", "tag": "Tutorial",
		"difficulty": "Easy", "levels": "Level 1-2",
		"summary": "Goblins seized the keep and put out its lantern. Climb the hill, reclaim the flame-stone, and bring back the light before the dead wake.",
		"available": true},
	{"id": "coming_soon", "title": "More Adventures Coming Soon...", "tag": "",
		"summary": "", "available": false}
]

const START_SCENE: Dictionary = {"ashford_lantern": "S2"}
const DEFEAT_LINE: Dictionary = {"ashford_lantern": "DEFEAT_01"}

const SCENES: Dictionary = {
	"ashford_lantern": {
		"S2": {"type": "narration", "art": "01_prologue", "lines": ["PRO_01", "PRO_02", "PRO_03", "PRO_04"], "autosave": false, "next": "S2A"},
		"S2A": {"type": "narration", "art": "02_gate", "lines": ["GATE_01", "GATE_02", "GATE_03", "GATE_04", "GATE_05", "GATE_06"], "autosave": false, "next": "S2B"},
		"S2B": {"type": "narration", "art": "07_village", "lines": ["VIL_01", "VIL_02", "VIL_03"], "autosave": false, "next": "S3"},
		"S3": {"type": "narration", "art": "08_warden_office", "lines": ["OFF_01", "OFF_02", "OFF_03", "OFF_04", "OFF_05", "OFF_06", "OFF_07", "OFF_08", "OFF_09", "OFF_10"], "autosave": true, "next": "S3P"},
		# "lines" = cadangan selama layar belum mendukung "choice" (sama dengan CHOICE_B).
		"S3P": {"type": "choice", "art": "08_warden_office", "lines": ["CHOICE_B"],
			"choices": [
				{"line": "CHOICE_A", "skill": "Persuasion", "dc": 12,
					"success": {"lines": ["PER_OK", "ITEM_01"], "items": [{"id": "potion_of_healing", "qty": 1}]},
					"failure": {"lines": ["PER_FAIL"], "items": []}},
				{"line": "CHOICE_B"}],
			"autosave": false, "next": "S3E"},
		"S3E": {"type": "narration", "art": "08_warden_office", "lines": ["OFF_11", "OFF_12"], "autosave": false, "next": "S3R"},
		"S3R": {"type": "narration", "art": "02_gate", "lines": ["ROAD_01", "ROAD_02", "ROAD_03", "ROAD_04", "ROAD_05"], "autosave": false, "next": "E1"},
		"E1": {"type": "combat", "lines": [], "enemies": ["goblin_scout"], "autosave": false, "next": "S4"},
		"S4": {"type": "skill_check", "art": "03_courtyard", "lines": ["YARD_01", "YARD_02"], "skill": "Perception", "dc": 12,
			"success": {"lines": ["YARD_OK", "YARD_OK2"], "player_first": true},
			"failure": {"lines": ["YARD_FAIL", "YARD_FAIL2"], "player_first": false}, "autosave": true, "next": "E2"},
		# "enemies" = Perception gagal; "enemies_player_first" = berhasil (dibaca main.gd).
		"E2": {"type": "combat", "lines": [], "enemies": ["goblin_scout", "skeleton_archer", "goblin_scout"],
			"enemies_player_first": ["goblin_scout", "skeleton_archer"], "allies": ["keep_soldier"], "autosave": false, "next": "S4B"},
		"S4B": {"type": "narration", "art": "03_courtyard", "lines": ["AFT_01", "AFT_02"], "autosave": false, "next": "S5"},
		"S5": {"type": "rest", "art": "04_campfire", "lines": ["CAMP_01", "CAMP_02", "CAMP_03", "CAMP_04", "CAMP_05", "CAMP_06", "CAMP_07", "CAMP_08", "CAMP_09", "CAMP_10", "LVL_01"], "long_rest": true, "level_up_to": 2, "autosave": true, "next": "S5A"},
		"S5A": {"type": "narration", "art": "04_campfire", "lines": ["BOSS_00", "BOSS_01", "BRAM_01", "BOSS_02", "BOSS_03", "BOSS_04"], "autosave": false, "next": "E3"},
		"E3": {"type": "combat", "lines": [], "enemies": ["goblin_boss", "goblin_archer"], "allies": ["warden_maren"], "autosave": false, "next": "S5T"},
		"S5T": {"type": "narration", "art": "04_campfire", "lines": ["QUAKE_01"], "autosave": false, "next": "S5B"},
		"S5B": {"type": "narration", "art": "05_lantern_lit", "lines": ["LIGHT_01", "LIGHT_02", "LIGHT_03", "LIGHT_04"], "autosave": false, "next": "S5C"},
		"S5C": {"type": "narration", "art": "09_pendant_fade", "lines": ["PEND_01", "PEND_02", "PEND_03", "PEND_04", "PEND_05"], "autosave": false, "next": "S6"},
		"S6": {"type": "ending", "art": "06_ending", "lines": ["END_01", "END_02"], "autosave": false, "next": ""}
	}
}

const LINES: Dictionary = {
	"PRO_01": {"speaker": "", "text": "A hundred nights ago, goblins seized Ashford Keep and put out its lantern."},
	"PRO_02": {"speaker": "", "text": "The knights are stretched thin, guarding one village after another. None can be spared to retake the hill."},
	"PRO_03": {"speaker": "", "text": "Now the dead are beginning to wake."},
	"PRO_04": {"speaker": "", "text": "Climb the tower. Reclaim the flame-stone. Bring back the light."},
	"GATE_01": {"speaker": "", "text": "Your boots are worn thin when the village gate comes into view. Far up the hill, the tower of Ashford stands dark."},
	"GATE_02": {"speaker": "Bram", "text": "Halt! Uh... you're not a goblin."},
	"GATE_03": {"speaker": "Player", "text": "Not the last time I checked."},
	"GATE_04": {"speaker": "", "text": "You hand him your quest notice. The young soldier lowers his spear, a little ashamed."},
	"GATE_05": {"speaker": "Bram", "text": "The city guild's seal. So someone did read our letters."},
	"GATE_06": {"speaker": "Bram", "text": "Come with me. Don't stay outside once the sun is down."},
	"VIL_01": {"speaker": "", "text": "Boards cover the windows. A mother counts candles in her doorway."},
	"VIL_02": {"speaker": "", "text": "By the well, two old men argue in low voices about scratching sounds from the graveyard."},
	"VIL_03": {"speaker": "Bram", "text": "Nights here used to be boring. I miss that."},
	"OFF_01": {"speaker": "", "text": "A narrow room smelling of candle wax. A map of the keep lies on the table, weighed down by a dented helm."},
	"OFF_02": {"speaker": "", "text": "A pendant at the Warden's throat glows a faint gold."},
	"OFF_03": {"speaker": "Maren", "text": "A hundred nights ago they came all at once, as if someone had given a signal. We lost the keep before the second bell."},
	"OFF_04": {"speaker": "Player", "text": "You have knights. Why call for an outsider?"},
	"OFF_05": {"speaker": "Maren", "text": "Ashford is the largest village, not the only one. Goblins visit every one of these."},
	"OFF_06": {"speaker": "Maren", "text": "If I pull my swords and spears to storm the keep, by morning some village is ash."},
	"OFF_07": {"speaker": "Player", "text": "What do you need?"},
	"OFF_08": {"speaker": "Maren", "text": "The flame-stone. The goblins tore it from the lantern. Take it back, carry it to the top of the tower, and light it."},
	"OFF_09": {"speaker": "Player", "text": "Is that all?"},
	"OFF_10": {"speaker": "Maren", "text": "The rest is safe, in a place they cannot open."},
	"CHOICE_A": {"speaker": "Player", "text": "The keep is full of goblins and walking dead. That pay is too thin. (Persuasion DC 12)"},
	"CHOICE_B": {"speaker": "Player", "text": "I'll take the job."},
	"PER_OK": {"speaker": "Maren", "text": "You can count. Take a potion from my own supply. Keep it safe."},
	"PER_FAIL": {"speaker": "Maren", "text": "What I have is already on the table. This village hides no gold."},
	"ITEM_01": {"speaker": "", "text": "Potion added to your inventory."},
	"OFF_11": {"speaker": "Maren", "text": "Bram goes with you. I will follow by the old path once the villagers are under cover."},
	"OFF_12": {"speaker": "Bram", "text": "Me? I mean, of course. Me."},
	"ROAD_01": {"speaker": "", "text": "Night falls. The stone road climbs, slick with wet leaves. The keep's gate gapes, one door hanging crooked."},
	"ROAD_02": {"speaker": "Bram", "text": "I used to stand guard there. The door was straighter then."},
	"ROAD_03": {"speaker": "", "text": "Something small drops from the wall: a goblin scout, blowing a bone whistle."},
	"ROAD_04": {"speaker": "Goblin Scout", "text": "Human! Humans come back!"},
	"ROAD_05": {"speaker": "Bram", "text": "That one's yours. I'll watch the road behind us!"},
	"YARD_01": {"speaker": "", "text": "A broken arch, a cracked well, a toppled weapon rack. No sound at all, not even crickets."},
	"YARD_02": {"speaker": "Bram", "text": "Too quiet. I don't like this kind of quiet."},
	"YARD_OK": {"speaker": "", "text": "You catch the glint of an arrowhead behind the arch, and small tracks in the mud."},
	"YARD_OK2": {"speaker": "Player", "text": "Left. Behind the stones."},
	"YARD_FAIL": {"speaker": "", "text": "You only notice when a pebble drops behind you."},
	"YARD_FAIL2": {"speaker": "Bram", "text": "Ambush!"},
	"AFT_01": {"speaker": "", "text": "The fallen archer's bones keep twitching for a while."},
	"AFT_02": {"speaker": "Bram", "text": "That's an old guard uniform... He was buried before I was born."},
	"CAMP_01": {"speaker": "", "text": "A corner of the keep, out of the wind. A small fire. Above, the tower is a black shape against the stars."},
	"CAMP_02": {"speaker": "", "text": "Maren slips through a gap in the wall, his cloak full of thorns."},
	"CAMP_03": {"speaker": "Maren", "text": "Still alive. Good."},
	"CAMP_04": {"speaker": "Bram", "text": "One of the old guards is up and walking, Warden."},
	"CAMP_05": {"speaker": "Maren", "text": "...With the lantern dark, the guardian's aura does not reach them."},
	"CAMP_06": {"speaker": "Player", "text": "What aura?"},
	"CAMP_07": {"speaker": "Maren", "text": "The light drives off goblins. What keeps the dead asleep is the First Warden's sword, deep beneath the tower."},
	"CAMP_08": {"speaker": "Maren", "text": "The lantern only carries its voice to the valley."},
	"CAMP_09": {"speaker": "Player", "text": "And the sword is safe?"},
	"CAMP_10": {"speaker": "Maren", "text": "Sealed away. Get some sleep."},
	"LVL_01": {"speaker": "", "text": "You rest, and wake stronger. You are now level 2."},
	"BOSS_00": {"speaker": "", "text": "A round courtyard. The tower rises without a single crack, while everything around it lies in ruin."},
	"BOSS_01": {"speaker": "", "text": "On the steps sits the goblin boss, the flame-stone burning orange in his fist."},
	"BRAM_01": {"speaker": "Bram", "text": "I'll hold the lower gate, so nothing comes up behind you."},
	"BOSS_02": {"speaker": "Goblin Boss", "text": "Hot stone mine! Robe Man says, while dark, hill belongs to goblins!"},
	"BOSS_03": {"speaker": "Maren", "text": "Robe Man? Who?"},
	"BOSS_04": {"speaker": "Goblin Boss", "text": "Ask your corpse later."},
	"QUAKE_01": {"speaker": "", "text": "Far below your feet, the stone floor shudders once. You both take it for the echo of the fight."},
	"LIGHT_01": {"speaker": "", "text": "Winding stairs, a cold wind. At the top stands a lantern as tall as a man, its heart empty."},
	"LIGHT_02": {"speaker": "", "text": "You set the flame-stone inside. For a moment, nothing. Then golden light bursts gently and pours down the hill."},
	"LIGHT_03": {"speaker": "", "text": "It sweeps over fields and rooftops. In the forest, goblin cries fade away."},
	"LIGHT_04": {"speaker": "Bram", "text": "Look! You can see the village again!"},
	"PEND_01": {"speaker": "", "text": "Maren smiles for the first time. He looks down, waiting for his pendant to shine in answer to the sword."},
	"PEND_02": {"speaker": "", "text": "The pendant flickers. Dims. Goes dark."},
	"PEND_03": {"speaker": "Maren", "text": "No..."},
	"PEND_04": {"speaker": "Player", "text": "What is it?"},
	"PEND_05": {"speaker": "Maren", "text": "The light is burning. But nothing answers from below."},
	"END_01": {"speaker": "", "text": "Dawn in the valley. Kitchen smoke rises. For the first time in a hundred nights, Ashford sleeps."},
	"END_02": {"speaker": "", "text": "The villagers think it is over. Only three people on the hill know the night has not ended."},
	"DEFEAT_01": {"speaker": "", "text": "Your strength fails, and the lantern stays dark. For now."}
}
