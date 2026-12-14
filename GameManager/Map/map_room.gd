class_name MapRoom
extends Button

signal room_selected(room: MapRoom)

var data: RoomData

@onready var room_label: Label = $RoomLabel
@onready var room_icon: TextureRect = $RoomIcon

const ROOM_ICONS: Dictionary = {
	RoomData.RoomType.COMBAT: preload("res://assets/run_map_icons/combat.png"),
	RoomData.RoomType.ELITE: preload("res://assets/run_map_icons/elite.png"),
	RoomData.RoomType.HEALING: preload("res://assets/run_map_icons/healing.png"),
	RoomData.RoomType.CARD: preload("res://assets/run_map_icons/card.png"),
	RoomData.RoomType.ITEM: preload("res://assets/run_map_icons/item.png"),
	RoomData.RoomType.BUFF: preload("res://assets/run_map_icons/buff.png"),
	RoomData.RoomType.RANDOM: preload("res://assets/run_map_icons/random.png"),
	RoomData.RoomType.BOSS: preload("res://assets/run_map_icons/boss.png"),
}


func setup(room_data: RoomData) -> void:
	data = room_data
	text = ""
	custom_minimum_size = Vector2(100, 100)
	size = custom_minimum_size
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	update_visual()
	tooltip_text = get_room_description()


func update_visual() -> void:
	if data == null:
		return

	room_icon.texture = ROOM_ICONS.get(data.room_type, ROOM_ICONS[RoomData.RoomType.RANDOM])
	room_icon.visible = room_icon.texture != null
	room_label.text = get_room_name()
	room_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	room_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	room_label.add_theme_font_size_override("font_size", 14)

	custom_minimum_size = Vector2(100, 100)
	size = custom_minimum_size
	if data.completed:
		modulate = Color(0.5, 0.5, 0.5)
		disabled = true
	elif data.available:
		modulate = Color.WHITE
		disabled = false
	else:
		modulate = Color(0.55, 0.55, 0.55)
		disabled = true


func get_room_name() -> String:
	if data == null:
		return "Room"
	match data.room_type:
		RoomData.RoomType.COMBAT:
			return "Combat"
		RoomData.RoomType.ELITE:
			return "Elite"
		RoomData.RoomType.HEALING:
			return "Healing"
		RoomData.RoomType.CARD:
			return "Card"
		RoomData.RoomType.ITEM:
			return "Item"
		RoomData.RoomType.BUFF:
			return "Buff"
		RoomData.RoomType.RANDOM:
			return "Random"
		RoomData.RoomType.BOSS:
			return "Boss"
	return "Room"


func set_room_display(symbol: String, room_name: String) -> void:
	# Compatibility helper for older callers.
	room_label.text = room_name


func get_room_description() -> String:
	if data == null:
		return "Unknown Room"
	match data.room_type:
		RoomData.RoomType.COMBAT:
			return "Normal Combat\nFight a standard card opponent."
		RoomData.RoomType.ELITE:
			return "Elite Combat\nFight a powerful opponent for better rewards."
		RoomData.RoomType.HEALING:
			return "Healing Room\nRecover health."
		RoomData.RoomType.CARD:
			return "Card Room\nChoose a new card."
		RoomData.RoomType.ITEM:
			return "Item Room\nGain a useful item."
		RoomData.RoomType.BUFF:
			return "Buff Room\nGain a one combat bonus."
		RoomData.RoomType.RANDOM:
			return "Unknown Room\nAnything could happen."
		RoomData.RoomType.BOSS:
			return "Boss\nDefeat the final opponent."
	return "Unknown Room"


func _pressed() -> void:
	if data == null:
		return
	if not data.available:
		return
	AudioManager.play_sfx("room_select")
	room_selected.emit(self)
