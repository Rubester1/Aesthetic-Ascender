extends Control

#idk how to link between different machines on network/not done yet



var votes: Dictionary
var is_open := false
var time_left := 0.0
var actionvon: String = "" #action being voted on
var link: Keybind_changing
var winkey := ""
var status = 0

#0 -> no vote rn
#1 ->vote rn
#2 -> sucessful vote
#3 -> failed vote 

func _ready() -> void:
	pass
	

func _process(delta: float) -> void: #should count down timer someone check 
	if not is_open:
		return
	time_left -= delta
	if time_left <= 0.0:
		close_vote()

func start_vote(action) -> bool:
	if is_open or link.keybinds.values().has(action): #if action alr exists or another vote is open
		return false
	actionvon = action
	votes.clear()
	is_open = true
	time_left = 15.0
	status = 1
	return true
	
func _on_keyboard_key_pressed(key: String) -> void: #idk what this is it was here before
	print(key)

func cast_vote(voter_id, key) -> bool: #link to whatever causes the vote to be cast
	if not is_open or key == KEY_NONE:
		return false
	if votes.get(voter_id) == key:
		return false
	votes[voter_id] = key #make it so this is shared with other players
	return true;

func get_tally() -> Dictionary:
	var tally: Dictionary = {}
	for v in votes:
		var k = votes[v]
		tally[k] = tally.get(k,0) + 1
	return tally

func close_vote() -> void:
	if not is_open:
		return
	is_open = false
	
	var tally := get_tally()
	var ranktally: Array = tally.keys()
	ranktally.shuffle()
	ranktally.sort_custom(func(a,b): return tally[a] > tally[b]) #sorts all the votes from largest # of votes to lowest # votes (shuffle before serves for tiebreakers)
	
	for k in ranktally:
		if link.bindkey(k, actionvon) == 0:
			winkey = k
			status = 2
			return
	status = 3
	
#to whoever is linking this to ui:
	#winkey is the key that won and was bound
	#status 0 means taht there is no vote
	#status 1 print sec remaining or whatever
	#status 2 key was bound, print that "Action was bound to key"
	#status 3 vote failed, reattempt the vote
