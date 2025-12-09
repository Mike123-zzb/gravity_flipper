# A node wrapper of SMFSM.
extends SMBase
class_name FSM

@export var states: Array[SMState]:
	set(v):
		_fsm.states = v
	get:
		return _fsm.states
@export var start_state: SMState:
	set(v):
		_fsm.start_state = v
	get:
		return _fsm.start_state

@export_storage var _fsm:= SMFSM.new()


# Initialize and enter _fsm.
func _ready() -> void:
	if _fsm.id.is_empty():
		_fsm.id = &"default"

	assert(_fsm)
	_fsm.initialized(self)
	for s in _fsm.states:
		assert(not s is SMFSM, "Should not contain SMFSM.")
		s.initialized(self)

	_fsm._entered()


func _physics_process(delta: float) -> void:
	_fsm._physics_tick(delta)


func _process(delta: float) -> void:
	_fsm._tick(delta)


func transit_to(to_state_id: StringName) -> void:
	_fsm.transit_to(to_state_id)


# Get current state id.
func get_current_state() -> StringName:
	return _fsm._get_current_state().back()
