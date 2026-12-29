extends Node3D

@export var label: Label3D

func _ready() -> void:
	label.text = ""

func first_subtitles() -> void:
	label.text = "السلام عليكم"
	await get_tree().create_timer(2).timeout
	label.text = ""
	await get_tree().create_timer(4).timeout
	label.text = "ندري إن عندكم أحلام كبيرة"
	await get_tree().create_timer(3).timeout
	label.text = "لكن أبسط أمنياتكم إنكم تدرسون في صف يحميكم"
	await get_tree().create_timer(4).timeout
	label.text = "من حرّ الصيف وبرد الشتا"
	await get_tree().create_timer(2.5).timeout
	label.text = "وفي مكان تحسّون فيه بالراحة والأمان"
	await get_tree().create_timer(3).timeout
	label.text = "واليوم، يايين نفرّح قلوبكم ونبشّركم"
	await get_tree().create_timer(4).timeout
	label.text = "الخير وصلكم أهل الخير سمعوا عن معاناتكم"
	await get_tree().create_timer(4).timeout
	label.text = "وآمنوا بأحلامكم"
	await get_tree().create_timer(2).timeout
	label.text = "وحبّوا يكونون جزء من مستقبلكم"
	await get_tree().create_timer(2).timeout
	label.text = "وتبرّعوا ببناء مدرسة يديدة لكم"
	await get_tree().create_timer(3).timeout
	label.text = "من صفوف متهالكة وظروف صعبة"
	await get_tree().create_timer(3).timeout
	label.text = "إلى مدرسة جميلة وآمنة"
	await get_tree().create_timer(2.5).timeout
	label.text = "تليق فيكم وبأحلامكم"
	await get_tree().create_timer(2).timeout
	label.text = "تتعلّمون فيها براحة"
	await get_tree().create_timer(2).timeout
	label.text = "وتكبر فيها طموحاتكم"
	await get_tree().create_timer(2).timeout
	label.text = "وتخطون فيها أولى خطواتكم نحو مستقبل أجمل"
	await get_tree().create_timer(5.5).timeout
	label.text = ""

func first_subtitles_english() -> void:
	label.text = "Peace be upon you"
	await get_tree().create_timer(2).timeout
	label.text = ""
	await get_tree().create_timer(4).timeout
	label.text = "We know you have big dreams"
	await get_tree().create_timer(2.32).timeout
	label.text = "yet your simplest wish is to study in a classroom that shelters you"
	await get_tree().create_timer(3.93).timeout
	label.text = "from the summer heat and winter cold"
	await get_tree().create_timer(2.49).timeout
	label.text = "in a place where you feel\ncomfortable and safe"
	await get_tree().create_timer(2.95).timeout
	label.text = "Today, we’re here to bring joy to your hearts and\nshare some wonderful news"
	await get_tree().create_timer(4.94).timeout
	label.text = "kindness has found its way to you"
	await get_tree().create_timer(2.39).timeout
	label.text = "Generous donors heard about your struggles\nbelieved in your dreams"
	await get_tree().create_timer(4.06).timeout
	label.text = "and wanted to be part of your future"
	await get_tree().create_timer(2.28).timeout
	label.text = "They have donated to build a new school for you"
	await get_tree().create_timer(3.08).timeout
	label.text = "From deteriorating classrooms and difficult conditions"
	await get_tree().create_timer(3.3).timeout
	label.text = "to a beautiful, safe school that you and your dreams deserve"
	await get_tree().create_timer(4.26).timeout
	label.text = "A place where you can learn comfortably"
	await get_tree().create_timer(2.16).timeout
	label.text = "nurture your ambitions"
	await get_tree().create_timer(1.48).timeout
	label.text = "and take your first steps towards a brighter future"
	await get_tree().create_timer(2.92).timeout
	label.text = ""

func second_subtitles() -> void:
	label.text = "لا يزال هناك الكثير من الأطفال"
	await get_tree().create_timer(2.7).timeout
	label.text = "الذين يواجهون ظروفاً قاسية في سبيل التعلّم"
	await get_tree().create_timer(4.3).timeout
	label.text = "وينتظرون فرصة لتحقيق أحلامهم"
	await get_tree().create_timer(4).timeout
	label.text = "ساهم في بناء مدرسة"
	await get_tree().create_timer(2.5).timeout
	label.text = "وكن سبباً في بناء مستقبل"
	await get_tree().create_timer(3).timeout
	label.text = ""

func second_subtitles_english() -> void:
	label.text = "Many children still face harsh conditions"
	await get_tree().create_timer(2).timeout
	label.text = "in their pursuit of education"
	await get_tree().create_timer(2.5).timeout
	label.text = "waiting for an opportunity to fulfil their dreams"
	await get_tree().create_timer(1.5).timeout
	label.text = "Help build a school..."
	await get_tree().create_timer(3).timeout
	label.text = "and be part of building a brighter future"
	await get_tree().create_timer(3).timeout
	label.text = ""
