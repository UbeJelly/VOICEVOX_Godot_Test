extends Node

var voicevox = preload("res://VOICEVOXClient.tscn").instantiate()

func _ready() -> void:
	add_child(voicevox)

	var dialogue := "Hello, I am Zundamon! This is an example on using voice box!"
	var speaker := 3
	voicevox.post_audio_query(dialogue, speaker)
	await voicevox.request_completed

	# Here we are making a new AudioQuery to store the data we get from request and use it later
	var zundamon_query := AudioQuery.new()
	zundamon_query.data = voicevox.audio_query.get_data() # Set the received data
	zundamon_query.name = "Zundamon"
	add_child(zundamon_query, true)
	print("\nZundamon's query:\n"+JSON.stringify(zundamon_query.data, "\t")+"\n")

	# This is where we synthesize the AudioQuery into speech
	voicevox.post_synthesis(zundamon_query.get_data())
