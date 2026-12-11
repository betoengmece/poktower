extends Node

func _ready() -> void:
	apply.call_deferred()

func button_style(button: Button, primary: bool) -> void:
	for state in ["normal", "hover", "pressed", "focus"]:
		var box := StyleBoxFlat.new()
		box.bg_color = Color("#efab57") if primary else Color("#15393c")
		if state == "hover": box.bg_color = box.bg_color.lightened(0.12)
		if state == "pressed": box.bg_color = box.bg_color.darkened(0.12)
		box.border_color = Color("#ffe5ac") if primary or state == "focus" else Color("#5a8680")
		box.set_border_width_all(2)
		box.set_corner_radius_all(8)
		if state == "focus": box.draw_center = false
		button.add_theme_stylebox_override(state, box)
	for color_name in ["font_color","font_focus_color","font_hover_color","font_pressed_color"]:
		button.add_theme_color_override(color_name, Color("#163033") if primary else Color("#fff0cb"))

func apply() -> void:
	var scene := get_parent()
	if scene.has_node("Control/TOWERPOKEMON"):
		var control: Control = scene.get_node("Control")
		var backdrop := TextureRect.new()
		var picture := Image.new()
		if picture.load_webp_from_buffer(FileAccess.get_file_as_bytes("res://art/cover.webp")) == OK:
			backdrop.texture = ImageTexture.create_from_image(picture)
			backdrop.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			backdrop.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
			backdrop.mouse_filter = Control.MOUSE_FILTER_IGNORE
			control.add_child(backdrop)
			control.move_child(backdrop,0)
			backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
			control.get_node("TOWERPOKEMON").hide()
		var menu: VBoxContainer = control.get_node("VBoxContainer")
		menu.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
		menu.offset_left = 80
		menu.offset_right = -80
		menu.offset_top = -257
		menu.offset_bottom = -36
		menu.add_theme_constant_override("separation", 10)
		for entry in [["StartGame","Jogar",88],["Options","Opções",53],["Quit","Sair",53]]:
			var btn: Button = menu.get_node(entry[0])
			btn.text = entry[1]
			btn.custom_minimum_size.y = entry[2]
			button_style(btn,entry[0] == "StartGame")
	else:
		var panel: ColorRect = scene.get_node("Control/ColorRect")
		panel.color = Color("#173437")
		var group: VBoxContainer = scene.get_node("Control/VBoxContainer")
		group.get_node("Title").text = "Escolha sua equipe"
		group.get_node("Title").add_theme_color_override("font_color", Color("#ffdf9c"))
		group.get_node("CounterLabel").add_theme_color_override("font_color", Color("#a5d1c0"))
		button_style(group.get_node("StartButton"),true)
