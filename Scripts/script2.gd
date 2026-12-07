extends Node3D

@export var label: Label3D

func _ready() -> void:
	label.text = ""

func first_subtitles() -> void:
	label.text = "السلام عليكم ورحمة الله"
	await get_tree().create_timer(2).timeout
	label.text = ""
	await get_tree().create_timer(4).timeout
	label.text = "كيف حالكم يا أبطال؟ أتمنى أن تكونوا بخير"
	await get_tree().create_timer(4).timeout
	label.text = "لقد جئناكم اليوم بخبر سعيد!"
	await get_tree().create_timer(3).timeout
	label.text = "لقد قام أحد المتبرعين الكرام"
	await get_tree().create_timer(2.5).timeout
	label.text = "بالمساهمة في بناء مدرسة جديدة لكم"
	await get_tree().create_timer(3).timeout
	label.text = "لتكون مكاناً آمناً وجميلاً تتعلمون فيه وتحققون أحلامكم."
	await get_tree().create_timer(5.5).timeout
	label.text = ""

func second_subtitles() -> void:
	label.text = "من مدرسة متهالكة"
	await get_tree().create_timer(2).timeout
	label.text = "إلى مستقبل مليء بالأمل"
	await get_tree().create_timer(2.5).timeout
	label.text = "قد تبني مدرسة"
	await get_tree().create_timer(1.5).timeout
	label.text = "لكنك في الحقيقة تبني أجيالاً"
	await get_tree().create_timer(3).timeout
	label.text = "ساهم في توفير بيئة تعليمية آمنة ومناسبة للأطفال"
	await get_tree().create_timer(5).timeout
	label.text = "وكن سبباً في صناعة مستقبل أفضل"
	await get_tree().create_timer(3).timeout
	label.text = "جمعية دبي الخيرية"
	await get_tree().create_timer(2).timeout
	label.text = "شكراً لكل من ساهم في بناء الأمل"
	await get_tree().create_timer(3).timeout
	label.text = ""
