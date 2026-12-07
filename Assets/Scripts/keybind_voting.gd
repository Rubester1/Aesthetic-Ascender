extends Control

#idk how to link between different machines on network/not done yet

@export var vote_time: float = 15.0
signal vote_ended(winner: Key)

var votes: Dictionary[int, Key]
## Action being voted on
var actionvon: String = ""
var keybind_interface: Keybind_changing
var status: VoteStatus = VoteStatus.NO_VOTE
var BindStatus := keybind_interface.BindStatus

enum VoteStatus {
	NO_VOTE,
	IN_PROGRESS,
	SUCCESS,
	FAILED
}

## Starts a new vote. Returns `true` iff the vote is created.
func start_vote(action) -> bool:
	# Failure cases:
	if _is_open():
		return false
	if _is_bound(action):
		status = VoteStatus.FAILED
		return false
	
	actionvon = action
	votes.clear()
	
	# Start vote timer
	var timer = get_tree().create_timer(vote_time)
	timer.timeout.connect(close_vote)
	
	status = VoteStatus.IN_PROGRESS
	return true

func _on_keyboard_key_pressed(key: String) -> void: #idk what this is it was here before
	print(key)

## Casts a vote, returns `true` iff the vote is successful.
## `client_id` is the Client ID provided by GDSync.
func cast_vote(client_id: int, key: Key) -> bool: #link to whatever causes the vote to be cast
	if not _is_open() or key == KEY_NONE:
		return false
	if votes.get(client_id) == key:
		return false
	votes[client_id] = key #make it so this is shared with other players
	return true;

## Tallies up the votes to create a count dict.
func get_tally() -> Dictionary[Key, int]:
	var tally: Dictionary[Key, int] = {}
	for voter in votes:
		var key_name = votes[voter]
		tally[key_name] = tally.get(key_name,0) + 1
	return tally

## Closes the votes. Silently fails if no vote is open.
func close_vote() -> void:
	if not _is_open():
		return
	
	var tally: Dictionary[Key, int] = get_tally()
	var keys_ranked: Array[Key] = tally.keys()
	
	# sort all the keys in descending order by no. of votes
	# (shuffle serves for tiebreakers)
	keys_ranked.shuffle()
	keys_ranked.sort_custom(func(a,b): return tally[a] > tally[b])
	
	# Not sure if we want it to cycle through other keys if the first fails...
	# - George
	for key in keys_ranked:
		if _attempt_keybind(key, actionvon):
			vote_ended.emit(key)
			status = VoteStatus.SUCCESS
			return
	status = VoteStatus.FAILED

## Helper func. Returns `true` iff an action is already bound.
func _is_bound(action: String) -> bool:
	return keybind_interface.keybinds.values().has(action)

## Helper func. Attempts to bind `key` to `action`. Returns `true` iff binding is successful.
func _attempt_keybind(key: Key, action: String) -> bool:
	return keybind_interface.bindkey(key, actionvon) == BindStatus.SUCCESS

## Helper func. Returns `true` iff a vote is in progress.
func _is_open() -> bool:
	return status == VoteStatus.IN_PROGRESS

#to whoever is linking this to ui:
	#winkey is the key that won and was bound
	#status 0 means taht there is no vote
	#status 1 print sec remaining or whatever
	#status 2 key was bound, print that "Action was bound to key"
	#status 3 vote failed, reattempt the vote
