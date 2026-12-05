extends Control

const STROKES_PATH := "user://autosave.json"
const UNDO_LIMIT := 30
const MIN_POINT_DIST := 2.0

var strokes: Array = []
var current_points := PackedVector2Array()
var current_widths := PackedFloat32Array()
var active_touch := -1
var undo_stack: Array = []
var redo_stack: Array = []
var ink_color := Color.WHITE
var brush_size := 6.0

var undo_button: Button
var redo_button: Button


func _ready() -> void:
	_build_ui()
	_load_autosave()
	var timer := Timer.new()
	timer.wait_time = 5.0
	timer.autostart = true
	timer.timeout.connect(_save_autosave)
	add_child(timer)


func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_PAUSED or what == NOTIFICATION_WM_CLOSE_REQUEST:
		_save_autosave()


func _build_ui() -> void:
	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_TOP_WIDE)
	panel.offset_left = 8.0
	panel.offset_right = -8.0
	panel.offset_top = 8.0
	var bar := HBoxContainer.new()
	bar.add_theme_constant_override("separation", 10)
	panel.add_child(bar)
	add_child(panel)

	undo_button = _add_button(bar, "Undo", _undo)
	redo_button = _add_button(bar, "Redo", _redo)

	var color_button := ColorPickerButton.new()
	color_button.custom_minimum_size = Vector2(72, 56)
	color_button.color = ink_color
	color_button.color_changed.connect(_set_color)
	bar.add_child(color_button)

	var size_label := Label.new()
	size_label.text = "Size"
	size_label.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	bar.add_child(size_label)

	var slider := HSlider.new()
	slider.min_value = 1.0
	slider.max_value = 64.0
	slider.step = 1.0
	slider.value = brush_size
	slider.custom_minimum_size = Vector2(240, 56)
	slider.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	slider.value_changed.connect(_set_brush_size)
	bar.add_child(slider)

	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	bar.add_child(spacer)

	_add_button(bar, "Clear", _confirm_clear)
	_update_buttons()


func _add_button(bar: HBoxContainer, text: String, action: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(96, 56)
	button.pressed.connect(action)
	bar.add_child(button)
	return button


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and active_touch == -1:
			active_touch = event.index
			_begin_stroke(event.position, event.pressure)
		elif not event.pressed and event.index == active_touch:
			_end_stroke()
			active_touch = -1
	elif event is InputEventScreenDrag and event.index == active_touch:
		_extend_stroke(event.position, event.pressure)


func _begin_stroke(pos: Vector2, pressure: float) -> void:
	undo_stack.append(strokes.duplicate(true))
	if undo_stack.size() > UNDO_LIMIT:
		undo_stack.pop_front()
	redo_stack.clear()
	current_points = PackedVector2Array([pos])
	current_widths = PackedFloat32Array([_stroke_width(pressure)])
	_update_buttons()
	queue_redraw()


func _extend_stroke(pos: Vector2, pressure: float) -> void:
	if current_points.size() > 0 and pos.distance_to(current_points[current_points.size() - 1]) < MIN_POINT_DIST:
		return
	current_points.append(pos)
	current_widths.append(_stroke_width(pressure))
	queue_redraw()


func _end_stroke() -> void:
	if current_points.is_empty():
		return
	strokes.append({
		"points": current_points,
		"widths": current_widths,
		"color": ink_color,
	})
	current_points = PackedVector2Array()
	current_widths = PackedFloat32Array()
	queue_redraw()
	_save_autosave()


func _stroke_width(pressure: float) -> float:
	var p := pressure if pressure > 0.0 else 0.5
	return brush_size * (0.35 + 1.3 * p)


func _draw() -> void:
	for stroke in strokes:
		_draw_stroke(stroke)
	if not current_points.is_empty():
		_draw_stroke({
			"points": current_points,
			"widths": current_widths,
			"color": ink_color,
		})


func _draw_stroke(stroke: Dictionary) -> void:
	var points: PackedVector2Array = stroke["points"]
	var widths: PackedFloat32Array = stroke["widths"]
	var color: Color = stroke["color"]
	if points.size() == 1:
		draw_circle(points[0], widths[0] * 0.5, color)
		return
	for i in range(points.size() - 1):
		draw_line(points[i], points[i + 1], color, (widths[i] + widths[i + 1]) * 0.5, true)


func _set_color(color: Color) -> void:
	ink_color = color


func _set_brush_size(value: float) -> void:
	brush_size = value


func _undo() -> void:
	if undo_stack.is_empty():
		return
	redo_stack.append(strokes.duplicate(true))
	strokes = undo_stack.pop_back()
	_update_buttons()
	queue_redraw()


func _redo() -> void:
	if redo_stack.is_empty():
		return
	undo_stack.append(strokes.duplicate(true))
	strokes = redo_stack.pop_back()
	_update_buttons()
	queue_redraw()


func _confirm_clear() -> void:
	var dialog := ConfirmationDialog.new()
	dialog.title = "Clear the page?"
	dialog.dialog_text = "This wipes the whole page. Nothing is kept."
	dialog.ok_button_text = "Yes, wipe it"
	dialog.cancel_button_text = "No, keep it"
	dialog.confirmed.connect(_clear_all)
	add_child(dialog)
	dialog.popup_centered()


func _clear_all() -> void:
	undo_stack.append(strokes.duplicate(true))
	if undo_stack.size() > UNDO_LIMIT:
		undo_stack.pop_front()
	redo_stack.clear()
	strokes.clear()
	_update_buttons()
	queue_redraw()
	_save_autosave()


func _update_buttons() -> void:
	undo_button.disabled = undo_stack.is_empty()
	redo_button.disabled = redo_stack.is_empty()


func _save_autosave() -> void:
	var data := []
	for stroke in strokes:
		var points := []
		for point in stroke["points"]:
			points.append([point.x, point.y])
		data.append({
			"points": points,
			"widths": Array(stroke["widths"]),
			"color": (stroke["color"] as Color).to_html(),
		})
	var file := FileAccess.open(STROKES_PATH, FileAccess.WRITE)
	if file == null:
		return
	file.store_string(JSON.stringify(data))
	file.close()


func _load_autosave() -> void:
	if not FileAccess.file_exists(STROKES_PATH):
		return
	var file := FileAccess.open(STROKES_PATH, FileAccess.READ)
	if file == null:
		return
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	file.close()
	if typeof(parsed) != TYPE_ARRAY:
		return
	strokes.clear()
	for entry in parsed:
		if typeof(entry) != TYPE_DICTIONARY:
			continue
		var points := PackedVector2Array()
		for p in entry.get("points", []):
			points.append(Vector2(float(p[0]), float(p[1])))
		var widths := PackedFloat32Array()
		for w in entry.get("widths", []):
			widths.append(float(w))
		strokes.append({
			"points": points,
			"widths": widths,
			"color": Color(str(entry.get("color", "#ffffff"))),
		})
	_update_buttons()
	queue_redraw()
