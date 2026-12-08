extends Node3D

@export var label: Label3D

func first_speech() -> void:
	label.text = "السلام عليكم"
	await get_tree().create_timer(1.5).timeout
	label.text = "للأسف، الماي هني مب متوفّر"
	await get_tree().create_timer(2.8).timeout
	label.text = "أقرب بئر لهم وايد بعيد\nتعال ويانا"
	await get_tree().create_timer(4).timeout
	label.text = ""

func second_speech() -> void: 
	label.text = "تخيّل إن المصلّين كل يوم\nيقطعون هالمسافة"
	await get_tree().create_timer(3).timeout
	label.text = "بس عشان يحصلون على شويّة ماي\nيتوضّون فيها"
	await get_tree().create_timer(4).timeout
	label.text = "ويمكن ما يحصلون"
	await get_tree().create_timer(2).timeout
	label.text = ""

func third_speech() -> void:
	label.text = "يبدو ان ليس هناك مياه هنا أيضا"
	await get_tree().create_timer(2.8).timeout
	label.text = "دعنا نعود ونفكر بحل اخر"
	await get_tree().create_timer(2.2).timeout
	label.text = ""

func forth_speech() -> void:
	label.text = "وندري إن هالمعاناة"
	await get_tree().create_timer(1.7).timeout
	label.text = "تكون أصعب على كبار السن\nوالمرضى واليهال"
	await get_tree().create_timer(3.3).timeout
	label.text = "وندري إن كل اللي يتمنّونه"
	await get_tree().create_timer(2).timeout
	label.text = "بئر قريب من المسجد\nيريحهم من تعب هالمشوار"
	await get_tree().create_timer(3.75).timeout
	label.text = "ويخلّيهم يؤدّون عبادتهم براحة وطمأنينة"
	await get_tree().create_timer(3.5).timeout
	label.text = ""

func fifth_speech() -> void:
	label.text = "لكن اليوم، يايين نبشّركم بخبر يفرّح قلوبكم"
	await get_tree().create_timer(4.65).timeout
	label.text = "الخير وصلكم\nوفي ناس من أهل الخير حسّوا بمعاناتكم"
	await get_tree().create_timer(5).timeout
	label.text = "وتبرّعوا بحفر بئر حذال المسيد"
	await get_tree().create_timer(3).timeout
	label.text = "عشان يخفّفون عنكم هالتعب"
	await get_tree().create_timer(2.3).timeout
	label.text = "وييسّرون عليكم عبادتكم"
	await get_tree().create_timer(3).timeout
	label.text = ""

func sixth_speech() -> void:
	label.text = "اجعل من عطائك سبيلاً لتيسير عبادة"
	await get_tree().create_timer(3.5).timeout
	label.text = "وسبباً في راحة مصلٍّ"
	await get_tree().create_timer(2).timeout
	label.text = "وأثراً طيباً في قلوبٍ قد لا تعرف اسمك"
	await get_tree().create_timer(4.5).timeout
	label.text = "لكنها تذكرك في دعائها"
	await get_tree().create_timer(3.2).timeout
	label.text = "ساهم في حفر بئر... ليبقى أثر عطائك"
	await get_tree().create_timer(4).timeout
	label.text = "ويدوم أجرك بإذن الله"
	await get_tree().create_timer(3).timeout
	label.text = ""

func first_speech_english() -> void:
	label.text = "Peace be upon you..."
	await get_tree().create_timer(1.3).timeout
	label.text = "Unfortunately, there is no water available here"
	await get_tree().create_timer(3).timeout
	label.text = "The nearest well is quite far away\ncome with us"
	await get_tree().create_timer(4).timeout
	label.text = ""

func second_speech_english() -> void: 
	label.text = "Imagine having to walk\nthis distance every day"
	await get_tree().create_timer(3.2).timeout
	label.text = "just to find enough water\nto perform ablution"
	await get_tree().create_timer(3).timeout
	label.text = "knowing that sometimes there may be\nno water at all"
	await get_tree().create_timer(3).timeout
	label.text = ""

func third_speech_english() -> void:
	label.text = "It seems there is no water here either"
	await get_tree().create_timer(2.3).timeout
	label.text = "let's go back and think of another solution"
	await get_tree().create_timer(2.5).timeout
	label.text = ""

func forth_speech_english() -> void:
	label.text = "We know how much harder"
	await get_tree().create_timer(1.3).timeout
	label.text = "this daily struggle is for\nthe elderly, the sick, and children"
	await get_tree().create_timer(4.1).timeout
	label.text = "And we know that all they wish for"
	await get_tree().create_timer(2).timeout
	label.text = "is a well near the mosque, one that\nspares themthe hardship of this journey"
	await get_tree().create_timer(4).timeout
	label.text = "and allows them to worship in comfort and peace"
	await get_tree().create_timer(3.5).timeout
	label.text = ""

func fifth_speech_english() -> void:
	label.text = "But today, we’re here to share some news\nthat will bring joy to your hearts"
	await get_tree().create_timer(4.4).timeout
	label.text = "Kindness has found its way to you\nGenerous donors heard about your struggles"
	await get_tree().create_timer(4.7).timeout
	label.text = "and donated to build a water well beside the mosque"
	await get_tree().create_timer(3).timeout
	label.text = "easing your hardship and making it easier"
	await get_tree().create_timer(2.4).timeout
	label.text = "for you to perform your daily acts of worship"
	await get_tree().create_timer(3).timeout
	label.text = ""

func sixth_speech_english() -> void:
	label.text = "Let your generosity ease someone’s worship"
	await get_tree().create_timer(3).timeout
	label.text = "bring comfort to a worshipper"
	await get_tree().create_timer(2).timeout
	label.text = "and leave a lasting impression on hearts"
	await get_tree().create_timer(2.3).timeout
	label.text = "that may not know your name"
	await get_tree().create_timer(1.5).timeout
	label.text = "yet remember you in their prayers"
	await get_tree().create_timer(2).timeout
	label.text = "Help build a water well"
	await get_tree().create_timer(1.6).timeout
	label.text = "let the impact of your generosity live on"
	await get_tree().create_timer(3).timeout
	label.text = "and may your reward endure, by the grace of Allah"
	await get_tree().create_timer(4).timeout
	label.text = ""
