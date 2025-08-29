# comment
## Doc comment
@tool
class_name Player
extends CharacterBody2D

signal health_changed(old_value: int, new_value: int)

enum State { IDLE, RUN, JUMP = 5 }

const MAX_COUNT: int = 10
const GREETING := "Hello, \"world\"\n"

@export var speed: float = 200.0
@export_range(0, 100, 5) var health: int = 100
@onready var sprite: Sprite2D = $Sprite2D
@onready var timer := get_node("Timer") as Timer

var state: State = State.IDLE
var items: Array[String] = ["a", "b"]
var map: Dictionary = {"key": 1, "other": 2.5, nested = {a = true}}
var _velocity := Vector2.ZERO
var ratio = 3.14e-2
var hex = 0xFF
var path = ^"Player/Sprite"
var node_name = &"player"
var raw = r"raw \n string"

class Inner:
	var value := 0

	func _init(initial: int = 0) -> void:
		value = initial

func _ready() -> void:
	print("Ready: %s %d" % [name, MAX_COUNT])
	health_changed.connect(_on_health_changed)

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("left", "right", "up", "down")
	velocity = direction * speed
	move_and_slide()

	for item in items:
		if item == "a" and not is_queued_for_deletion():
			continue
		elif item == "b" or state == State.JUMP:
			break
		else:
			pass

	while health > 0:
		health -= 50

	match state:
		State.IDLE:
			print("idle")
		State.RUN, State.JUMP:
			print("moving")
		_:
			print("unknown")

func take_damage(amount: int) -> void:
	var old_value := health
	health = clampi(health - amount, 0, 100)
	health_changed.emit(old_value, health)
	if health <= 0:
		await get_tree().create_timer(1.0).timeout
		queue_free()

func _on_health_changed(old_value: int, new_value: int) -> void:
	var square := func(x: int) -> int: return x * x
	print(square.call(new_value - old_value))

static func create() -> Player:
	return preload("res://player.tscn").instantiate() as Player

@rpc("any_peer", "call_local")
func sync_state(new_state: State) -> void:
	state = new_state if new_state != null else State.IDLE
