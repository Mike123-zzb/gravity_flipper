# Base state
@abstract
extends Resource
class_name SMState


@export var id: StringName:
	set(v):
		resource_name = v
		notify_property_list_changed()
	get:
		return resource_name

## the key is target state id, the value is boolean expression used for evaluation.
@export var transition_expressions: Dictionary[StringName, String]

# Expression -> State id
var transitions :Dictionary[Expression, StringName]

var _sm :SMBase

func _init() -> void:
	resource_local_to_scene = true

func initialized(state_machine: SMBase) -> void:
	assert(not id.is_empty(), "id should not be empty.")
	_sm = state_machine

	# Setup transitions.
	for s_id in transition_expressions:
		var exp_text := transition_expressions[s_id]
		var expression := Expression.new()
		var err := expression.parse(exp_text)
		assert(err == OK, expression.get_error_text())
		transitions[expression] = s_id

	# Call custom initialization callback.
	_initialized(state_machine)

## Initialization, call once.
func _initialized(_state_machine: SMBase) -> void:
	pass


## Called when entered this state.
func _entered() -> void:
	pass


## Like _process()
func _tick(_delta: float) -> void:
	pass


## Like _physics_process()
func _physics_tick(_delta: float) -> void:
	pass


## Called before exiting this state.
func _exiting() -> void:
	pass


## Get current state id.
func _get_current_state() -> Array[StringName]:
	var ret : Array[StringName]
	ret.push_back(id)
	return ret

## Try to transit to next state, return next state id, or an empty string.
func try_transit() -> StringName:
	for expr in transitions:
		var success := expr.execute([], _sm) as bool
		assert(not expr.has_execute_failed(), expr.get_error_text())
		if success:
			return transitions[expr]
	return &""
