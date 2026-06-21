# VOICEVOX Godot Test

This is a test repo and there are 2 examples here, namely `Example 1 - Basic TTS` and `Example 2 - Instance Container and Store Data` scenes.

The default scene to run (F5) is `Example 1 - Basic TTS`, but `Example 2 - Instance Container and Store Data` can run as currently edited scene (F6).

### Example 1 - Basic TTS
```gdscript
extends Node

var voicevox = preload("res://VOICEVOXClient.tscn").instantiate()

func _ready() -> void:
	add_child(voicevox)

	voicevox.set_speech_settings(3, 1.15, 0.05, 1.45, 2.0, 0.1, 0.1)
	voicevox.text_to_speech("Hello world! This is voice box gee doh. It's nice to meet you!")
```

### Example 2 - Instance Container and Store Data
```gdscript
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
```

## Links
| Project        | Repository                                 | About        |
|----------------|--------------------------------------------|--------------|
| VOICEVOX Godot | https://github.com/UbeJelly/VOICEVOX_Godot | API wrapper  |
| VOICEVOX repo  | https://github.com/VOICEVOX/voicevox       | Github repo  |
| VOICEVOX site  | https://voicevox.hiroshiba.jp              | main website |