
extends Node2D

# ==================================================
# MYTHWEAVER
# PROTOTYPE 0.3.1 - DIAGONAL MOVEMENT
# MOBILE FIRST / GODOT 4.8
# ==================================================

# GRID SETTINGS

const TILE_SIZE = 64
const GRID_WIDTH = 12
const GRID_HEIGHT = 8
const GRID_ORIGIN = Vector2(80, 80)

# MOVEMENT SETTINGS

const MAX_MOVEMENT = 6

# TEMPORARY DUNGEON OBSTACLES

const BLOCKED_TILES = [
	Vector2i(5, 2),
	Vector2i(5, 3),
	Vector2i(5, 4),
	Vector2i(8, 5),
	Vector2i(8, 6)]

func is_tile_walkable(position: Vector2i) -> bool:

	if not is_inside_grid(position):
		return false

	if BLOCKED_TILES.has(position):
		return false

	return true

const MOVE_DURATION = 0.15

# UI SETTINGS

const CONFIRM_RECT = Rect2(870, 350, 140, 60)
const CANCEL_RECT = Rect2(1020, 350, 140, 60)

# CHARACTER SETTINGS

var player_grid_position: Vector2i = Vector2i(2, 2)
var player_pixel_position: Vector2 = Vector2.ZERO

# MOVEMENT STATE

var is_selected: bool = false
var is_moving: bool = false

var selected_destination: Vector2i = Vector2i(-1, -1)

var proposed_path: Array[Vector2i] = []
var movement_distance: int = 0


# ==================================================
# INITIALIZATION
# ==================================================

func _ready() -> void:

	player_pixel_position = grid_to_pixel(
		player_grid_position
	)

	print("================================")
	print("MYTHWEAVER 0.3.1")
	print("DIAGONAL MOVEMENT ENABLED")
	print("================================")

	queue_redraw()


# ==================================================
# GRID UTILITIES
# ==================================================

func grid_to_pixel(position: Vector2i) -> Vector2:

	return GRID_ORIGIN + Vector2(
		position.x * TILE_SIZE + TILE_SIZE / 2.0,
		position.y * TILE_SIZE + TILE_SIZE / 2.0
	)


func is_inside_grid(position: Vector2i) -> bool:

	return (
		position.x >= 0
		and position.x < GRID_WIDTH
		and position.y >= 0
		and position.y < GRID_HEIGHT
	)


func clear_destination() -> void:

	selected_destination = Vector2i(-1, -1)

	proposed_path.clear()

	movement_distance = 0

	queue_redraw()


func cancel_selection() -> void:

	if is_moving:
		return

	is_selected = false

	clear_destination()

	print("MOVEMENT CANCELLED")


# ==================================================
# DRAW SYSTEM
# ==================================================

func _draw() -> void:

	# TITLE

	draw_string(
		ThemeDB.fallback_font,
		Vector2(80, 40),
		"MYTHWEAVER",
		HORIZONTAL_ALIGNMENT_LEFT,
		-1,
		28,
		Color.WHITE
	)

	draw_string(
		ThemeDB.fallback_font,
		Vector2(80, 65),
		"WEAVE YOUR OWN LEGEND",
		HORIZONTAL_ALIGNMENT_LEFT,
		-1,
		14,
		Color.GOLD
	)

	# GRID

	for x in range(GRID_WIDTH):

		for y in range(GRID_HEIGHT):

			var tile_position = GRID_ORIGIN + Vector2(
				x * TILE_SIZE,
				y * TILE_SIZE
			)

			var tile_rect = Rect2(
				tile_position,
				Vector2(TILE_SIZE, TILE_SIZE)
			)

			var tile_color = Color(0.18, 0.20, 0.18)

			if (x + y) % 2 == 0:

				tile_color = Color(0.24, 0.27, 0.23)

			draw_rect(
				tile_rect,
				tile_color
			)

			draw_rect(
				tile_rect,
				Color(0.40, 0.45, 0.38),
				false,
				1.0
			)

# DRAW BLOCKED TILES

			if BLOCKED_TILES.has(Vector2i(x, y)):

				draw_rect(
					tile_rect,
					Color(0.35, 0.20, 0.18)
)

				draw_rect(
					tile_rect,
					Color(0.75, 0.30, 0.20),
					false,
					3.0
)

				draw_string(
					ThemeDB.fallback_font,
					tile_position + Vector2(20, 42),
					"X",
					HORIZONTAL_ALIGNMENT_LEFT,
					-1,
					24,
					Color.WHITE
)

	# PATH PREVIEW

	if is_selected:

		for tile in proposed_path:

			var path_rect = Rect2(
				GRID_ORIGIN + Vector2(
					tile.x * TILE_SIZE,
					tile.y * TILE_SIZE
				),
				Vector2(TILE_SIZE, TILE_SIZE)
			)

			var path_color = Color(
				0.1, 0.55, 0.9, 0.35
			)

			if movement_distance > MAX_MOVEMENT:

				path_color = Color(
					0.9, 0.15, 0.1, 0.35
				)

			draw_rect(
				path_rect,
				path_color
			)

	# DESTINATION PREVIEW

	if is_inside_grid(selected_destination):

		var destination_rect = Rect2(
			GRID_ORIGIN + Vector2(
				selected_destination.x * TILE_SIZE,
				selected_destination.y * TILE_SIZE
			),
			Vector2(TILE_SIZE, TILE_SIZE)
		)

		var destination_color = Color.GREEN

		if movement_distance > MAX_MOVEMENT:

			destination_color = Color.RED

		draw_rect(
			destination_rect,
			Color(
				destination_color.r,
				destination_color.g,
				destination_color.b,
				0.30
			)
		)

		draw_rect(
			destination_rect,
			destination_color,
			false,
			3.0
		)

	# PLAYER TOKEN

	draw_circle(
		player_pixel_position,
		22,
		Color(0.25, 0.65, 1.0)
	)

	draw_circle(
		player_pixel_position,
		10,
		Color.WHITE
	)

	# SELECTION RING

	if is_selected:

		draw_arc(
			player_pixel_position,
			29,
			0,
			TAU,
			48,
			Color.YELLOW,
			3.0
		)

	# PLAYER STATUS PANEL

	draw_string(
		ThemeDB.fallback_font,
		Vector2(900, 120),
		"PLAYER STATUS",
		HORIZONTAL_ALIGNMENT_LEFT,
		-1,
		22,
		Color.WHITE
	)

	draw_string(
		ThemeDB.fallback_font,
		Vector2(900, 165),
		"Class: Warrior",
		HORIZONTAL_ALIGNMENT_LEFT,
		-1,
		18,
		Color.WHITE
	)

	draw_string(
		ThemeDB.fallback_font,
		Vector2(900, 200),
		"HP: 20 / 20",
		HORIZONTAL_ALIGNMENT_LEFT,
		-1,
		18,
		Color.GREEN
	)

	# MOVEMENT PANEL

	draw_string(
		ThemeDB.fallback_font,
		Vector2(900, 255),
		"MOVEMENT",
		HORIZONTAL_ALIGNMENT_LEFT,
		-1,
		18,
		Color.YELLOW
	)

	if not is_selected:

		draw_string(
			ThemeDB.fallback_font,
			Vector2(900, 290),
			"Select Warrior",
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			16,
			Color.WHITE
		)

	elif proposed_path.is_empty():

		draw_string(
			ThemeDB.fallback_font,
			Vector2(900, 290),
			"Choose destination",
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			16,
			Color.WHITE
		)

	else:

		var distance_color = Color.GREEN

		if movement_distance > MAX_MOVEMENT:

			distance_color = Color.RED

		draw_string(
			ThemeDB.fallback_font,
			Vector2(900, 290),
			"Distance: %d / %d tiles" % [
				movement_distance,
				MAX_MOVEMENT
			],
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			16,
			distance_color
		)

		# CONFIRM BUTTON

		var confirm_color = Color(0.12, 0.45, 0.20)

		if movement_distance > MAX_MOVEMENT:

			confirm_color = Color(0.30, 0.30, 0.30)

		draw_rect(
			CONFIRM_RECT,
			confirm_color
		)

		draw_rect(
			CONFIRM_RECT,
			Color.GREEN if movement_distance <= MAX_MOVEMENT else Color.GRAY,
			false,
			2.0
		)

		draw_string(
			ThemeDB.fallback_font,
			CONFIRM_RECT.position + Vector2(30, 37),
			"CONFIRM",
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			16,
			Color.WHITE
		)

		# CANCEL BUTTON

		draw_rect(
			CANCEL_RECT,
			Color(0.45, 0.15, 0.15)
		)

		draw_rect(
			CANCEL_RECT,
			Color.RED,
			false,
			2.0
		)

		draw_string(
			ThemeDB.fallback_font,
			CANCEL_RECT.position + Vector2(40, 37),
			"CANCEL",
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			16,
			Color.WHITE
		)


# ==================================================
# INPUT HANDLING
# ==================================================

func _unhandled_input(event: InputEvent) -> void:

	if is_moving:
		return

	# KEYBOARD INPUT

	if event is InputEventKey:

		if not event.pressed or event.echo:
			return

		# CONFIRM

		if event.keycode == KEY_ENTER or event.keycode == KEY_SPACE:

			confirm_movement()
			return

		# CANCEL

		if event.keycode == KEY_ESCAPE:

			cancel_selection()
			return

		# DIRECTION INPUT

		var direction = Vector2i.ZERO

		match event.keycode:

			# CARDINAL

			KEY_W, KEY_UP:
				direction = Vector2i(0, -1)

			KEY_S, KEY_DOWN:
				direction = Vector2i(0, 1)

			KEY_A, KEY_LEFT:
				direction = Vector2i(-1, 0)

			KEY_D, KEY_RIGHT:
				direction = Vector2i(1, 0)

			# DIAGONAL

			KEY_Q:
				direction = Vector2i(-1, -1)

			KEY_E:
				direction = Vector2i(1, -1)

			KEY_Z:
				direction = Vector2i(-1, 1)

			KEY_C:
				direction = Vector2i(1, 1)

		if direction != Vector2i.ZERO and is_selected:

			update_keyboard_destination(direction)

	# MOUSE INPUT

	elif event is InputEventMouseButton:

		if (
			event.button_index == MOUSE_BUTTON_LEFT
			and event.pressed
		):

			handle_tap(to_local(event.position))

	# TOUCHSCREEN INPUT

	elif event is InputEventScreenTouch:

		if event.pressed:

			handle_tap(to_local(event.position))


# ==================================================
# KEYBOARD DESTINATION PREVIEW
# ==================================================

func update_keyboard_destination(direction: Vector2i) -> void:

	if not is_selected:
		return

	var current_target = player_grid_position

	if is_inside_grid(selected_destination):

		current_target = selected_destination

	var new_target = current_target + direction

	if not is_inside_grid(new_target):
		return

	update_destination(new_target)


# ==================================================
# TOUCH / MOUSE SELECTION
# ==================================================

func handle_tap(position: Vector2) -> void:

	# CONFIRM BUTTON

	if not proposed_path.is_empty():

		if CONFIRM_RECT.has_point(position):

			confirm_movement()
			return

		# CANCEL BUTTON

		if CANCEL_RECT.has_point(position):

			clear_destination()
			print("DESTINATION CLEARED")
			return

	# SELECT PLAYER TOKEN

	var distance_to_player = position.distance_to(
		player_pixel_position
	)

	if distance_to_player <= 30:

		if is_selected:

			cancel_selection()

		else:

			is_selected = true

			clear_destination()

			print("WARRIOR SELECTED")

		queue_redraw()
		return

	# DESTINATION SELECTION

	if not is_selected:
		return

	var target = Vector2i(
		floori(
			(position.x - GRID_ORIGIN.x) / TILE_SIZE
		),
		floori(
			(position.y - GRID_ORIGIN.y) / TILE_SIZE
		)
	)

	if not is_inside_grid(target):
		return

	update_destination(target)


# ==================================================
# MOVEMENT PREVIEW
# ==================================================

func update_destination(target: Vector2i) -> void:

	if not is_selected:
		return

	if target == player_grid_position:

		clear_destination()
		return

	var path = find_path(
		player_grid_position,
		target
	)

	if path.is_empty():
		return

	selected_destination = target

	proposed_path = path

	movement_distance = proposed_path.size()

	# PLAYER POSITION REMAINS UNCHANGED

	print(
		"PREVIEW: ",
		movement_distance,
        " MOVEMENT POINTS"
	)

	queue_redraw()


# ==================================================
# 8-DIRECTIONAL PATHFINDING - BFS
# ==================================================


func find_path(
	start: Vector2i,
	target: Vector2i
) -> Array[Vector2i]:

	# VALIDATE DESTINATION

	if not is_tile_walkable(target):
		return []

	var queue: Array[Vector2i] = [start]

	var came_from: Dictionary = {}

	came_from[start] = start

	# 8 DIRECTIONS

	var directions = [
		Vector2i(0, -1),
		Vector2i(0, 1),
		Vector2i(-1, 0),
		Vector2i(1, 0),

		Vector2i(-1, -1),
		Vector2i(1, -1),
		Vector2i(-1, 1),
		Vector2i(1, 1)]

	# BREADTH FIRST SEARCH

	while not queue.is_empty():

		var current = queue.pop_front()

		if current == target:
			break

		for direction in directions:

			var next_position = current + direction

			# CHECK GRID AND OBSTACLE

			if not is_tile_walkable(next_position):
				continue

			if came_from.has(next_position):
				continue

			# DIAGONAL CORNER RESTRICTION

			if direction.x != 0 and direction.y != 0:

				var horizontal_tile = Vector2i(
					current.x + direction.x,
					current.y)

				var vertical_tile = Vector2i(
					current.x,
					current.y + direction.y)

				if not is_tile_walkable(horizontal_tile):
					continue

				if not is_tile_walkable(vertical_tile):
					continue

			came_from[next_position] = current

			queue.append(next_position)

	# CHECK IF DESTINATION IS REACHABLE

	if not came_from.has(target):
		return []

	# RECONSTRUCT PATH

	var path: Array[Vector2i] = []

	var current_position = target

	while current_position != start:

		path.push_front(current_position)

		current_position = came_from[current_position]

	return path



# ==================================================
# MOVEMENT CONFIRMATION
# ==================================================

func confirm_movement() -> void:

	if is_moving:
		return

	if not is_selected:
		return

	if proposed_path.is_empty():
		return

	# MOVEMENT LIMIT VALIDATION

	if movement_distance > MAX_MOVEMENT:

		print("MOVEMENT EXCEEDED!")

		return

	# SAVE CONFIRMED PATH

	var confirmed_path: Array[Vector2i] = []

	for tile in proposed_path:

		confirmed_path.append(tile)

	print(
		"MOVEMENT CONFIRMED: ",
		movement_distance,
        " TILES"
	)

	# RESET PREVIEW

	is_selected = false

	clear_destination()

	# EXECUTE MOVEMENT

	execute_movement(confirmed_path)


# ==================================================
# SMOOTH TOKEN ANIMATION
# ==================================================

func set_player_pixel_position(value: Vector2) -> void:

	player_pixel_position = value

	queue_redraw()


func execute_movement(path: Array[Vector2i]) -> void:

	is_moving = true

	for next_tile in path:

		var target_position = grid_to_pixel(next_tile)

		var tween = create_tween()

		tween.tween_method(
			set_player_pixel_position,
			player_pixel_position,
			target_position,
			MOVE_DURATION
		)

		await tween.finished

		player_grid_position = next_tile

		queue_redraw()

	is_moving = false

	print("MOVEMENT COMPLETED")

	print(
		"NEW POSITION: ",
		player_grid_position
	)
