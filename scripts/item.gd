extends Panel


@export var itemimage: Texture
@export var itemname: String
@export var itemprice: String


func _ready():
	$MarginContainer/TextureRect/VBoxContainer/HBoxContainer2/TextureRect.texture = itemimage
	$MarginContainer/TextureRect/VBoxContainer/HBoxContainer/Label.text = itemname
	$MarginContainer/TextureRect/VBoxContainer/PanelContainer/TextureButton/HBoxContainer/Label.text = itemprice
	
	
	
	
