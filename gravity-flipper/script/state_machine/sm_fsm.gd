# FSM - Finite State Machine
# A FSM is a State, too.
extends SMState
class_name SMFSM

## All states of this FSM.
@export var states :Array[SMState]
@export var start_state: SMState

var _cur_state: SMState
var _name_to_state: Dictionary[StringName, SMState]

func initialized(state_machine: SMBase) -> void:
	assert(not states.is_empty())
	assert(start_state)
	assert(start_state in states)
	# Setup query map.
	for state in states:
		assert(not state.id in _name_to_state)
		_name_to_state[state.id] = state

	super(state_machine)

func _entered() -> void:
	_cur_state = start_state

# Tick current state and try to transit.
func _tick(delta: float) -> void:
	_cur_state._tick(delta)
	try_transit()


# Tick current state and try to transit.
func _physics_tick(delta: float) -> void:
	_cur_state._physics_tick(delta)
	try_transit()


func _exiting() -> void:
	_cur_state._exiting()


# Try to transit current state.
func try_transit() -> StringName:
	var to := _cur_state.try_transit()
	if not to.is_empty():
		transit_to(to)
	return super()


## Transit to next state manually.
func transit_to(next_state_id: StringName) -> void:
	assert(_cur_state)
	assert(_cur_state.id != next_state_id)
	assert(_name_to_state.has(next_state_id))
	var prev := _cur_state
	_cur_state._exiting()
	_cur_state = _name_to_state[next_state_id]
	_cur_state._entered()
	print("%s -> %s" % [prev.id, _cur_state.id])


func _get_current_state() -> Array[StringName]:
	assert(_cur_state)
	var ret :Array[StringName]
	ret.push_back(id)
	ret.append_array(_cur_state._get_current_state())
	return ret
