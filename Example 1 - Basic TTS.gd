extends Node

var voicevox = preload("res://VOICEVOXClient.tscn").instantiate()

func _ready() -> void:
	add_child(voicevox)

	voicevox.set_speech_settings(3, 1.15, 0.05, 1.45, 2.0, 0.1, 0.1)
	voicevox.text_to_speech("Hello world! This is voice box gee doh. It's nice to meet you!")
