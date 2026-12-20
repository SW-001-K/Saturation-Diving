extends Control

#For the time stamp UI
#Like my old algoprog assignments
@onready var time = $Time
@onready var date = $Time/Date
@onready var timer = $seconds

var hour = 4
var min = 11
var sec = 30
var colon = ":"
var colonVisible : bool = true

var month 
var day = 12 + Global.dayCount
# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var strHour = "%02d" % hour 
	var strMin =  "%02d" % min 
	var strSec =  "%02d" % sec 
	#some logics
	#this is for the text
	time.text = "AM " + strHour + colon + strMin + colon + strSec
	date.text = "Nov. " + str(day) + " 2012"
	
	#lets simulate the timer
	pass


#the passing of time
func Passing_Of_Time() -> void:
	var speed 
	#timer.wait_time = timer.wait_time * speed
	#still a bit janky
	if colonVisible:
		colon = " "
		colonVisible = false
	
	else: 
		colon = ":"
		colonVisible = true
	
	sec += 1
	
	if sec == 60:
		min += 1
		sec = 0
	
	if min == 60:
		hour += 1
		min = 0
		
	
	print("hey")
	pass # Replace with function body.
