extends Node3D

@export var label: Label3D

func first_speech() -> void:
	label.text = "السلام عليكم ورحمة الله وبركاته"
	await get_tree().create_timer(2.75).timeout
	label.text = ""

func second_speech() -> void:
	label.text = "هل لاحظت عدم توفر المياه\nفي هذا المسجد؟"
	await get_tree().create_timer(3).timeout
	label.text = "لقد ساهم أحد المتبرعين الكرام"
	await get_tree().create_timer(2.5).timeout
	label.text = "في حفر بئر لتوفير المياه\nللمسجد والمصلين"
	await get_tree().create_timer(3.5).timeout
	label.text = "واليوم، بفضل هذا العطاء"
	await get_tree().create_timer(2).timeout
	label.text = "أصبح بإمكاننا توفير المياه"
	await get_tree().create_timer(2.5).timeout
	label.text = "وإعادة الحياة إلى هذا المكان"
	await get_tree().create_timer(3).timeout
	label.text = "تعال معي، أريد أن أريك شيئاً"
	await get_tree().create_timer(3).timeout
	label.text = ""

func third_speech() -> void:
	label.text = "بفضل الله، ثم بعطاء أهل الخير"
	await get_tree().create_timer(3.5).timeout
	label.text = "أصبح الماء متوفراً هنا"
	await get_tree().create_timer(3).timeout
	label.text = ""
