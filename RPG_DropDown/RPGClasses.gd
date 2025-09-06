extends Control

@onready var drop_down = $OptionButton
@onready var class_label = $Class
@onready var description_label = $Description
@onready var skill_label = $Skills

var rpg_class = {}

func _ready():
	import_resources_data()
	add_class()

func import_resources_data():
	var file = FileAccess.open("res://RPG_Class_System - Sheet1.csv", FileAccess.READ)
	while !file.eof_reached():
		var data_set = Array(file.get_csv_line())
		rpg_class[rpg_class.size()] = data_set
	file.close()
	print(rpg_class)

func split_skills(skills):
	return skills.split(";",true,0)

func skill_selection(index):
	var count = 0
	var skill_list = skill_label.get_children()
	var available_skills = split_skills(rpg_class[index + 1][3])
	while count < available_skills.size():
		skill_list[count].text = str(available_skills[count])
		count += 1
	print(str(available_skills))

func add_class():
	var count = 1
	while count < rpg_class.size():
		drop_down.add_item(str(rpg_class[count][1]))
		count += 1

func _on_option_button_item_selected(index):
	class_label.text = str(rpg_class[index + 1][1])
	description_label.text = str(rpg_class[index + 1][2])
	skill_selection(index)
	


