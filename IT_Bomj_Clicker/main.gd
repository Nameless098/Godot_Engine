extends Control

const SAVE_PATH = "user://savegame.json"

@onready var score_label = $Panel/ScoreLabel
@onready var click_btn = $ClickButton
@onready var shop_panel = $ShopPanel
@onready var shop_toggle_btn = $ShopToggleButton
@onready var reset_button = $ResetButton
@onready var background_rect = $TextureRect
@onready var floating_text_scene = preload("res://floating_text.tscn")

@onready var upgrade_click_btn = $ShopPanel/ScrollContainer/VBoxContainer/UpgradeClickButton
@onready var keyboard_btn = $ShopPanel/ScrollContainer/VBoxContainer/KeyboardBtn
@onready var monitor_btn = $ShopPanel/ScrollContainer/VBoxContainer/MonitorBtn
@onready var chatgpt_btn = $ShopPanel/ScrollContainer/VBoxContainer/ChatGPTBtn
@onready var python_btn = $ShopPanel/ScrollContainer/VBoxContainer/PythonCourseBtn
@onready var ruby_btn = $ShopPanel/ScrollContainer/VBoxContainer/RubyBtn
@onready var hire_junior_btn = $ShopPanel/ScrollContainer/VBoxContainer/HireJuniorButton
@onready var rust_btn = $ShopPanel/ScrollContainer/VBoxContainer/RustBtn
@onready var csharp_btn = $ShopPanel/ScrollContainer/VBoxContainer/CSharpBtn
@onready var middle_btn = $ShopPanel/ScrollContainer/VBoxContainer/MiddleBtn
@onready var cpp_btn = $ShopPanel/ScrollContainer/VBoxContainer/CppBtn
@onready var c_btn = $ShopPanel/ScrollContainer/VBoxContainer/CBtn
@onready var presenior_btn = $ShopPanel/ScrollContainer/VBoxContainer/PreSeniorBtn
@onready var php_btn = $ShopPanel/ScrollContainer/VBoxContainer/PhpBtn
@onready var senior_btn = $ShopPanel/ScrollContainer/VBoxContainer/SeniorBtn
@onready var server_btn = $ShopPanel/ScrollContainer/VBoxContainer/ServerBtn
@onready var asm_btn = $ShopPanel/ScrollContainer/VBoxContainer/AsmBtn
@onready var startup_btn = $ShopPanel/ScrollContainer/VBoxContainer/StartupBtn
@onready var freelancer_btn = $ShopPanel/ScrollContainer/VBoxContainer/FreelancerBtn
@onready var buy_apartment_btn = $ShopPanel/ScrollContainer/VBoxContainer/BuyApartmentBtn
@onready var python_course_btn = $ShopPanel/ScrollContainer/VBoxContainer/PythonCourseBtn

var money: int = 0
var click_power: int = 1
var passive_income: int = 0
var room_level: int = 1

var energy_cost: int = 20
var keyboard_cost: int = 300
var monitor_cost: int = 15000
var chatgpt_cost: int = 1000
var python_cost: int = 100
var ruby_cost: int = 500
var junior_cost: int = 50
var rust_cost: int = 30000
var csharp_cost: int = 1500
var middle_cost: int = 5000
var cpp_cost: int = 12000
var c_cost: int = 5000
var presenior_cost: int = 25000
var php_cost: int = 200000
var senior_cost: int = 100000
var server_cost: int = 500000
var asm_cost: int = 80000
var startup_cost: int = 1000000
var freelancer_cost: int = 150

var python_count: int = 0
var ruby_count: int = 0
var csharp_count: int = 0
var c_count: int = 0
var cpp_count: int = 0
var rust_count: int = 0
var asm_count: int = 0
var php_count: int = 0
var apartment_cost: int = 5000

var python_commands: Array =["print('Hello World!')", "import os", "def hack_nasa():", "while True:", "for i in range(10):", "return 42", "class Hacker:", "sys.exit(0)","if money > 1000000:"]
var ruby_cmds: Array = ["puts 'Hello'", "def hack!", "yield", "gem install rails"]
var csharp_cmds: Array =["Console.WriteLine();", "public class Hacker", "using System;", "var obj = new();"]
var c_cmds: Array =["printf(\"Hack\");", "#include <stdio.h>", "int main()", "malloc(size);"]
var cpp_cmds: Array =["std::cout << \"Hi\";", "delete ptr;", "std::vector<int>", "template<T>"]
var rust_cmds: Array =["fn main()", "let mut x", "println!(\"{}\");", "cargo build"]
var asm_cmds: Array = ["MOV AX, BX", "JMP loop", "PUSH EBP", "INT 21H"]
var php_cmds: Array = ["echo \"Hello\";", "$var = $_GET;", "die();", "<?php"]


var rooms = [
	{"name": "Подвал", "cost": 0},
	{"name": "Панелька", "cost": 5000},
	{"name": "Однушку", "cost": 50000},
	{"name": "Двушку", "cost": 250000},
	{"name": "Трёшку", "cost": 1000000},
	{"name": "Москва-Сити", "cost": 5000000}
]
var backgrounds: Array =[
	preload("res://Level/bg_1.png"), 
	preload("res://Level/bg_2.png"), 
	preload("res://Level/bg_3.png"), 
	preload("res://Level/bg_4.png"), 
	preload("res://Level/bg_5.png"), 
	preload("res://Level/bg_6.png")  
]


func _ready() -> void:
	load_game()
	update_ui()
	shop_panel.visible = false
	
	var tween = create_tween().set_loops()
	tween.tween_property(buy_apartment_btn, "scale", Vector2(1.05, 1.05), 0.8)
	tween.tween_property(buy_apartment_btn, "scale", Vector2(1.0, 1.0), 0.8)

func update_ui() -> void:
	score_label.text = "Баланс: " + str(money) + " ₽\nДоход: " + str(passive_income) + " ₽/сек\nСила клика: " + str(click_power) + " ₽"
	
	if room_level <= backgrounds.size():
		background_rect.texture = backgrounds[room_level - 1]
	upgrade_click_btn.text = "Энергетик (+1 тапа)\nЦена: " + str(energy_cost) + " ₽"
	upgrade_click_btn.disabled = (money < energy_cost)
	
	keyboard_btn.text = "Клавиатура (+5 тапа)\nЦена: " + str(keyboard_cost) + " ₽"
	keyboard_btn.disabled = (money < keyboard_cost)
	
	monitor_btn.text = "Монитор (+25 тапа)\nЦена: " + str(monitor_cost) + " ₽"
	monitor_btn.disabled = (money < monitor_cost)
	
	chatgpt_btn.text = "ChatGPT (+50/сек)\nЦена: " + str(chatgpt_cost) + " ₽"
	chatgpt_btn.disabled = (money < chatgpt_cost)
	
	python_btn.text = "Курс Python (+1 тапа)\nЦена: " + str(python_cost) + " ₽"
	python_btn.disabled = (money < python_cost)
	
	ruby_btn.text = "Курс Ruby (+2 тапа)\nЦена: " + str(ruby_cost) + " ₽"
	ruby_btn.disabled = (money < ruby_cost)
	
	hire_junior_btn.visible = (room_level >= 2)
	hire_junior_btn.disabled = (money < junior_cost)
	hire_junior_btn.text = "Джун (+5/сек)\nЦена: " + str(junior_cost) + " ₽"
	
	rust_btn.visible = (room_level >= 2)
	rust_btn.disabled = (money < rust_cost)
	rust_btn.text = "Курс Rust (+50 тапа)\nЦена: " + str(rust_cost) + " ₽"
	
	csharp_btn.visible = (room_level >= 2)
	csharp_btn.disabled = (money < csharp_cost)
	csharp_btn.text = "Курс C# (+5 тапа)\nЦена: " + str(csharp_cost) + " ₽"
	
	middle_btn.visible = (room_level >= 3)
	middle_btn.disabled = (money < middle_cost)
	middle_btn.text = "Мидл (+300/сек)\nЦена: " + str(middle_cost) + " ₽"
	
	cpp_btn.visible = (room_level >= 3)
	cpp_btn.disabled = (money < cpp_cost)
	cpp_btn.text = "Курс C++ (+25 тапа)\nЦена: " + str(cpp_cost) + " ₽"
	
	c_btn.visible = (room_level >= 3)
	c_btn.disabled = (money < c_cost)
	c_btn.text = "Курс C (+10 тапа)\nЦена: " + str(c_cost) + " ₽"
	
	presenior_btn.visible = (room_level >= 4)
	presenior_btn.disabled = (money < presenior_cost)
	presenior_btn.text = "Пре-сеньор (+1500/сек)\nЦена: " + str(presenior_cost) + " ₽"
	
	php_btn.visible = (room_level >= 4)
	php_btn.disabled = (money < php_cost)
	php_btn.text = "Курс PHP (+250 тапа)\nЦена: " + str(php_cost) + " ₽"
	
	senior_btn.visible = (room_level >= 5)
	senior_btn.disabled = (money < senior_cost)
	senior_btn.text = "Сеньор (+7000/сек)\nЦена: " + str(senior_cost) + " ₽"
	
	server_btn.visible = (room_level >= 5)
	server_btn.disabled = (money < server_cost)
	server_btn.text = "Сервер (+25000/сек)\nЦена: " + str(server_cost) + " ₽"
	
	asm_btn.visible = (room_level >= 5)
	asm_btn.disabled = (money < asm_cost)
	asm_btn.text = "Курс ASM (+100 тапа)\nЦена: " + str(asm_cost) + " ₽"
	
	startup_btn.visible = (room_level >= 6)
	startup_btn.disabled = (money < startup_cost)
	startup_btn.text = "Стартап (+100000/сек)\nЦена: " + str(startup_cost) + " ₽"
	
	freelancer_btn.visible = (room_level >= 6)
	freelancer_btn.disabled = (money < freelancer_cost)
	freelancer_btn.text = "Индус (+15/сек)\nЦена: " + str(freelancer_cost) + " ₽"
	
	buy_apartment_btn.visible = (room_level < rooms.size())

	if buy_apartment_btn.visible:
		buy_apartment_btn.text = "Переехать в " + rooms[room_level]["name"] + "\nЦена: " + str(rooms[room_level]["cost"]) + " ₽"
		c_btn.visible = (room_level >= 3)
	c_btn.disabled = (money < c_cost)
	
	cpp_btn.visible = (room_level >= 3)
	cpp_btn.disabled = (money < cpp_cost)
	
	rust_btn.visible = (room_level >= 2)
	rust_btn.disabled = (money < rust_cost)
	
	asm_btn.visible = (room_level >= 5)
	asm_btn.disabled = (money < asm_cost)
	
	php_btn.visible = (room_level >= 4)
	php_btn.disabled = (money < php_cost)

func _on_click_button_pressed() -> void:
	money += click_power
	update_ui()
	
	var tween = create_tween()
	click_btn.scale = Vector2(0.9, 0.9)
	tween.tween_property(click_btn, "scale", Vector2(1, 1), 0.1)
	$ClickSound.play()
	spawn_code_text()

	var active_langs = []

	if python_count > 0: active_langs.append({"cmds": python_commands, "color": Color("#ffe873")})
	if ruby_count > 0:   active_langs.append({"cmds": ruby_cmds, "color": Color("#cc342d")})
	if csharp_count > 0: active_langs.append({"cmds": csharp_cmds, "color": Color("#9b4f96")})
	if c_count > 0:      active_langs.append({"cmds": c_cmds, "color": Color("#a8b9cc")})
	if cpp_count > 0:    active_langs.append({"cmds": cpp_cmds, "color": Color("#00599c")})
	if rust_count > 0:   active_langs.append({"cmds": rust_cmds, "color": Color("#dea584")})
	if asm_count > 0:    active_langs.append({"cmds": asm_cmds, "color": Color("#6e7681")})
	if php_count > 0:    active_langs.append({"cmds": php_cmds, "color": Color("#4f5d95")})

	if active_langs.size() > 0:
		var lang = active_langs.pick_random()

		var code_text = floating_text_scene.instantiate()
		code_text.text = lang["cmds"].pick_random()
		code_text.modulate = lang["color"]

		var screen_size = get_viewport_rect().size
		code_text.global_position = Vector2(randf_range(50, screen_size.x - 200), randf_range(50, screen_size.y - 100))
		add_child(code_text)
	else:
		var money_text = floating_text_scene.instantiate()
		money_text.text = "+" + str(click_power) + " ₽"
		money_text.modulate = Color.GREEN
		money_text.global_position = get_global_mouse_position()
		add_child(money_text)

func spawn_code_text() -> void:
	var active_langs = []
	if python_count > 0: active_langs.append({"cmds": python_commands, "color": Color("#ffe873")})
	if ruby_count > 0:   active_langs.append({"cmds": ruby_cmds,   "color": Color("#cc342d")})
	if csharp_count > 0: active_langs.append({"cmds": csharp_cmds, "color": Color("#9b4f96")})
	if c_count > 0:      active_langs.append({"cmds": c_cmds,      "color": Color("#a8b9cc")})
	if cpp_count > 0:    active_langs.append({"cmds": cpp_cmds,    "color": Color("#00599c")})
	if rust_count > 0:   active_langs.append({"cmds": rust_cmds,   "color": Color("#dea584")})
	if asm_count > 0:    active_langs.append({"cmds": asm_cmds,    "color": Color("#6e7681")})
	if php_count > 0:    active_langs.append({"cmds": php_cmds,    "color": Color("#4f5d95")})
	print("Языков в списке активных: ", active_langs.size(), " | python_count: ", python_count)
	
	if active_langs.size() > 0:
		var lang = active_langs.pick_random()
		var code_text = floating_text_scene.instantiate()
		
		code_text.text = lang["cmds"].pick_random()
		code_text.modulate = lang["color"]
		
		var screen_size = get_viewport_rect().size
		code_text.global_position = Vector2(randf_range(100, screen_size.x - 100), randf_range(100, screen_size.y - 100))
		add_child(code_text)

func _on_upgrade_click_button_pressed() -> void:
	if money >= energy_cost:
		money -= energy_cost
		click_power += 1
		energy_cost = int(energy_cost * 1.5)
		update_ui()
		save_game() 

func _on_ruby_btn_pressed() -> void:
	if money >= ruby_cost:
		money -= ruby_cost
		click_power += 1
		ruby_cost = int(ruby_cost * 1.6)
		ruby_count += 1 
		update_ui()
		save_game()

func _on_csharp_btn_pressed() -> void:
	if money >= csharp_cost:
		money -= csharp_cost
		click_power += 1
		csharp_cost = int(csharp_cost * 1.6) 
		csharp_count += 1 
		update_ui()
		save_game()

func _on_c_btn_pressed() -> void:
	if money >= c_cost:
		money -= c_cost
		click_power += 1
		c_cost = int(c_cost * 1.6) 
		c_count += 1 
		update_ui()
		save_game()

func _on_cpp_btn_pressed() -> void:
	if money >= cpp_cost:
		money -= cpp_cost
		click_power += 1
		cpp_cost = int(cpp_cost * 1.6) 
		cpp_count += 1 
		update_ui()
		save_game()

func _on_rust_btn_pressed() -> void:
	if money >= rust_cost:
		money -= rust_cost
		click_power += 1
		rust_cost = int(rust_cost * 1.6) 
		rust_count += 1 
		update_ui()
		save_game()

func _on_asm_btn_pressed() -> void:
	if money >= asm_cost:
		money -= asm_cost
		click_power += 1
		asm_cost = int(asm_cost * 1.6) 
		asm_count += 1 
		update_ui()
		save_game()

func _on_php_btn_pressed() -> void:
	if money >= php_cost:
		money -= php_cost
		click_power += 1
		php_count += 1 
		php_cost = int(php_cost * 1.6)
		update_ui()
		save_game()

func _on_buy_apartment_btn_pressed() -> void:
	if room_level < rooms.size():
		var cost = rooms[room_level]["cost"]
		if money >= cost:
			money -= cost
			room_level += 1
			update_ui()
			save_game()

func _on_python_course_btn_pressed() -> void:
	if money >= python_cost:
		money -= python_cost
		click_power += 1
		python_cost = int(python_cost * 1.6)
		python_count += 1 
		print("Python куплен! Новый count: ", python_count) 
		update_ui()
		save_game()

func _on_keyboard_btn_pressed() -> void:
	if money >= keyboard_cost:
		money -= keyboard_cost
		click_power += 5 
		keyboard_cost = int(keyboard_cost * 1.6)
		update_ui()
		save_game()

func _on_chat_gpt_btn_pressed() -> void:
	if money >= chatgpt_cost:
		money -= chatgpt_cost
		passive_income += 50 
		chatgpt_cost = int(chatgpt_cost * 1.6) 
		update_ui()
		save_game()

func _on_hire_junior_button_pressed() -> void:
	if money >= junior_cost:
		money -= junior_cost
		passive_income += 5
		junior_cost = int(junior_cost * 1.5)
		update_ui()
		save_game() 

func _on_freelancer_btn_pressed() -> void:
	if money >= freelancer_cost:
		money -= freelancer_cost
		passive_income += 15
		freelancer_cost = int(freelancer_cost * 1.6)
		update_ui()
		save_game()

func _on_middle_btn_pressed() -> void:
	if money >= middle_cost:
		money -= middle_cost
		passive_income += 300
		middle_cost = int(middle_cost * 1.6)
		update_ui()
		save_game()

func _on_pre_senior_btn_pressed() -> void:
	if money >= presenior_cost:
		money -= presenior_cost
		passive_income += 1500
		presenior_cost = int(presenior_cost * 1.6)
		update_ui()
		save_game()

func _on_senior_btn_pressed() -> void:
	if money >= senior_cost:
		money -= senior_cost
		passive_income += 7000
		senior_cost = int(senior_cost * 1.6)
		update_ui()
		save_game()

func _on_startup_btn_pressed() -> void:
	if money >= startup_cost:
		money -= startup_cost
		passive_income += 100000 
		startup_cost = int(startup_cost * 1.6)
		update_ui()
		save_game()

func _on_monitor_btn_pressed() -> void:
	if money >= monitor_cost:
		money -= monitor_cost
		click_power += 25
		monitor_cost = int(monitor_cost * 1.6)
		update_ui()
		save_game()

func _on_server_btn_pressed() -> void:
	if money >= server_cost:
		money -= server_cost
		passive_income += 25000
		server_cost = int(server_cost * 1.6)
		update_ui()
		save_game()

func _on_reset_button_pressed() -> void:
	if FileAccess.file_exists(SAVE_PATH):
		DirAccess.remove_absolute(SAVE_PATH)
	get_tree().reload_current_scene()

func _on_timer_timeout() -> void:
	money += passive_income
	update_ui()

func save_game() -> void:
	var data = {
		"money": money,
		"click_power": click_power,
		"passive_income": passive_income,
		"room_level": room_level,
		
		"energy_cost": energy_cost,
		"junior_cost": junior_cost,
		"keyboard_cost": keyboard_cost,
		"chatgpt_cost": chatgpt_cost,
		"python_cost": python_cost,
		"ruby_cost": ruby_cost,
		"rust_cost": rust_cost,
		"csharp_cost": csharp_cost,
		"middle_cost": middle_cost,
		"cpp_cost": cpp_cost,
		"c_cost": c_cost,
		"presenior_cost": presenior_cost,
		"php_cost": php_cost,
		"senior_cost": senior_cost,
		"server_cost": server_cost,
		"asm_cost": asm_cost,
		"startup_cost": startup_cost,
		"freelancer_cost": freelancer_cost,
		"apartment_cost": apartment_cost,
		
		"python_count": python_count,
		"ruby_count": ruby_count,
		"csharp_count": csharp_count,
		"c_count": c_count,
		"cpp_count": cpp_count,
		"rust_count": rust_count,
		"asm_count": asm_count,
		"php_count": php_count
	}
	
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file:
		var json_string = JSON.stringify(data)
		file.store_line(json_string)
		print("Игра сохранена успешно!")

func load_game() -> void:
	if FileAccess.file_exists(SAVE_PATH):
		var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		var json_string = file.get_line()
		var data = JSON.parse_string(json_string) 
		
		if data:
			money = data.get("money", 0)
			click_power = data.get("click_power", 1)
			passive_income = data.get("passive_income", 0)
			room_level = data.get("room_level", 1)

			energy_cost = data.get("energy_cost", 20)
			keyboard_cost = data.get("keyboard_cost", 300)
			monitor_cost = data.get("monitor_cost", 15000)
			chatgpt_cost = data.get("chatgpt_cost", 1000)
			python_cost = data.get("python_cost", 100)
			ruby_cost = data.get("ruby_cost", 500)
			junior_cost = data.get("junior_cost", 50)
			rust_cost = data.get("rust_cost", 30000)
			csharp_cost = data.get("csharp_cost", 1500)
			middle_cost = data.get("middle_cost", 5000)
			cpp_cost = data.get("cpp_cost", 12000)
			c_cost = data.get("c_cost", 5000)
			presenior_cost = data.get("presenior_cost", 25000)
			php_cost = data.get("php_cost", 200000)
			senior_cost = data.get("senior_cost", 100000)
			server_cost = data.get("server_cost", 500000)
			asm_cost = data.get("asm_cost", 80000)
			startup_cost = data.get("startup_cost", 1000000)
			freelancer_cost = data.get("freelancer_cost", 150)

			python_count = data.get("python_count", 0)
			ruby_count = data.get("ruby_count", 0)
			csharp_count = data.get("csharp_count", 0)
			c_count = data.get("c_count", 0)
			cpp_count = data.get("cpp_count", 0)
			rust_count = data.get("rust_count", 0)
			asm_count = data.get("asm_count", 0)
			php_count = data.get("php_count", 0)
			
			update_ui()

func _on_auto_save_timer_timeout() -> void:
	save_game()
	print("Игра автосохранена!") 

func _on_shop_toggle_button_pressed() -> void:
	shop_panel.visible = not shop_panel.visible
	
	if shop_panel.visible:
		shop_toggle_btn.text = "❌ Закрыть"
	else:
		shop_toggle_btn.text = "🛒 Магазин"

func _on_c_sharp_btn_pressed() -> void:
	if money >= csharp_cost:
		money -= csharp_cost
		click_power += 5 
		csharp_cost = int(csharp_cost * 1.6)
		csharp_count += 1
		update_ui()
		save_game()
