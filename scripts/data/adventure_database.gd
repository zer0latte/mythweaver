extends RefCounted

# Data adventure Playtest 1 (T-074), dari docs/ALUR_ADVENTURE_TUTORIAL.md.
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
		"S2": {"type": "narration", "lines": ["PRO_01", "PRO_02", "PRO_03", "PRO_04"], "autosave": false, "next": "S3"},
		"S3": {"type": "narration", "lines": ["GATE_01", "GATE_02", "GATE_03"], "autosave": true, "next": "E1"},
		"E1": {"type": "combat", "lines": [], "enemies": ["goblin_scout"], "autosave": false, "next": "S4"},
		"S4": {"type": "skill_check", "lines": ["YARD_01"], "skill": "Perception", "dc": 12,
			"success": {"lines": ["YARD_OK"], "player_first": true},
			"failure": {"lines": ["YARD_FAIL"], "player_first": false}, "autosave": true, "next": "E2"},
		"E2": {"type": "combat", "lines": ["ALLY_SOLDIER"], "enemies": ["goblin_scout", "skeleton_archer", "goblin_scout"], "allies": ["keep_soldier"], "autosave": false, "next": "S5"},
		"S5": {"type": "rest", "lines": ["CAMP_01", "CAMP_02", "CAMP_03", "CAMP_04"], "long_rest": true, "level_up_to": 2, "autosave": true, "next": "E3"},
		"E3": {"type": "combat", "lines": ["BOSS_00", "BOSS_01", "ALLY_MAREN"], "enemies": ["goblin_boss", "goblin_archer"], "allies": ["warden_maren"], "autosave": false, "next": "S5B"},
		"S5B": {"type": "narration", "lines": ["LIGHT_01"], "autosave": false, "next": "S6"},
		"S6": {"type": "ending", "lines": ["END_01", "END_02"], "autosave": false, "next": ""}
	}
}

const LINES: Dictionary = {
	"PRO_01": {"speaker": "", "text": "For a hundred nights, the great lantern above Ashford Keep has stayed dark."},
	"PRO_02": {"speaker": "", "text": "Without its light, the old dead stir, and goblins grow bold along the eastern road."},
	"PRO_03": {"speaker": "", "text": "In the village below, no one truly sleeps. They bar their doors, and they listen."},
	"PRO_04": {"speaker": "", "text": "You arrive at dusk with worn boots, a few belongings, and your name."},
	"GATE_01": {"speaker": "Maren", "text": "You came. Good. I had almost stopped hoping anyone would."},
	"GATE_02": {"speaker": "Maren", "text": "Goblins carried the lantern's flame-stone into the keep. Please, bring it home."},
	"GATE_03": {"speaker": "Maren", "text": "Take care. One of their scouts has already seen you."},
	"YARD_01": {"speaker": "", "text": "The courtyard is silent. Far too silent."},
	"YARD_OK": {"speaker": "", "text": "A bowstring creaks behind the broken arch. You hear it in time to move first."},
	"YARD_FAIL": {"speaker": "", "text": "Something shifts in the dark. By the time you turn, your enemies are ready."},
	"CAMP_01": {"speaker": "", "text": "Night falls. Warden Maren joins you and the soldier beside a small fire."},
	"CAMP_02": {"speaker": "Maren", "text": "Rest now. The goblin chief waits at the lantern tower."},
	"CAMP_03": {"speaker": "Soldier", "text": "I will hold the lower gate, so nothing comes up behind you."},
	"CAMP_04": {"speaker": "", "text": "You rest, and wake stronger than before."},
	"BOSS_00": {"speaker": "", "text": "At the foot of the lantern tower, a goblin chief clutches a glowing stone."},
	"BOSS_01": {"speaker": "", "text": "\"My shiny!\" the goblin chief snarls. \"Mine! You no take!\""},
	"DEFEAT_01": {"speaker": "", "text": "Your strength fails, and the lantern stays dark. For now."},
	"LIGHT_01": {"speaker": "", "text": "You set the flame-stone in its cradle. Maren lifts his torch beside yours, and the lantern catches."},
	"END_01": {"speaker": "", "text": "Light pours from the tower and spills across the valley."},
	"END_02": {"speaker": "", "text": "Tonight, for the first time in a hundred nights, Ashford sleeps."},
	"ALLY_SOLDIER": {"speaker": "Soldier", "text": "The Warden sent me. I will watch your back."},
	"ALLY_MAREN": {"speaker": "Maren", "text": "Stay close. We finish this together."}
}
