extends Node2D
var dialogue_template := [
	[
		"Hey, uh, I just wanted to let you know that the last guy said you smelled a bit like updog.",
		["What's updog?", "Exactly."],  # Real
		["*Sniff, sniff* No I don’t! \n>:(", "Then I s’pose you ain’t dog enough for this joint. Be seein’ ya."]  # Fake
	],
	[
		"So, what kind of music are you into?",
		["Ever heard of K.K. Slider or Three Dog Night?", "Right answer, homedog."],
		["I’m a bit of a jazz cat myself.", "A jazz what now??"]
	],
	[
		"You got a favorite Looney Toons character?",
		["Well I’m kind-of biased because my uncle is Wile E. Coyote.", "Haha, no way! Please, come on in. Drinks are on me once I go on break."],
		["Easy answer: Sylvester J. Pussycat Sr.", "...woof. No dog in their right mind would know that cat’s full name."]
	],
	[
		"I heard some folks are squirrelin’ their way into the line back there. That true?",
		["DID YOU SAY SQUIRREL?", "Sure did, pal. Head on in."],
		["Um… I dunno, I wasn’t really paying attention. I was kinda on my phone.", "What’s a phone?"],
	],
	[
		"Just one question: Who’s a good boy?",
		[":D <3 *wags tail*", "Now get on in there."],
		["Oh I don’t know… you are?", "Heh. Good one. Flattery won’t get you in here though, human."],
	],
	[
		"Boy do I have a bone to pick with some of these patrons.",
		["Bone?? I love bones!", "Guess you’re one of the good ones."],
		["I don’t even like bones so hopefully you don’t have one to pick with me.", "*Sigh* Well I do now…"],
	],
	[
		"I must say your outfit looks absolutely fetching!",
		["Thanks! I fetched it myself!", "That’s all I need to hear, get on in there!"],
		["Thanks! I bought it today at the store :)", "I've never seen *that* at Petco!"],
	],
	[
		"You into sports? I'm a big tennis guy, myself. It can be hard to find a court where dogs are allowed, though.",
		["Ain't no rule that says a dog can't play basketball!", "Haha, true that."],
		["Oh, that's not a problem for me. Pickleball is where it's at!", "Oh... hm..."],
	],
	[
		"Wow, I really dig your style!",
		["Thanks! I really dig *digging*!", "Then you're gonna *love* the mudslide they serve here."],
		["The only digging *I* do is with a shovel, amirite?", "If only being right was all it took to be let in."]
	]
]
var dialogue: Array

signal hide_dialogue_bubbles

const t := 3.0


func _ready() -> void:
	Global.play_final_dialogue.connect(play_final_dialogue)
	dialogue = dialogue_template.duplicate(true)
	dialogue.shuffle()

var first: String
var second: String
var third: String


func start_minigame(dogtype) -> void:
	Global.minigame_started.emit("dialogue")
	
	if dialogue.size() == 0:
		print("out of dialogues! reshuffling...")
		dialogue = dialogue_template.duplicate(true)
		dialogue.shuffle()
		
	var d = dialogue.pop_back()
	
	first = d[0]
	if dogtype == Global.DogType.REAL:
		second = d[1][0]
		third = d[1][1]
	else:
		second = d[2][0]
		third = d[2][1]
	
	
	Global.bouncer_bubble.emit(first, "lower")
	await get_tree().create_timer(t).timeout
	Global.guest_bubble.emit(second, "higher")
	Global.set_buttons_enabled.emit(true)
	await get_tree().create_timer(t).timeout

func play_final_dialogue() -> void:
	Global.bouncer_bubble.emit(third, "lower")

func cleanup() -> void:
	hide_dialogue_bubbles.emit()
