extends CanvasLayer

@onready var damage_flash = $DamageFlash
@onready var hitmarker = $Hitmarker

func _ready():
	damage_flash.color = Color(1, 0, 0, 0)
	hitmarker.modulate = Color(1, 1, 1, 0)


func _on_health_updated(health, max_health):
	$Health.text = "HP: " + str(health) + "/" + str(max_health)

func _on_ammo_updated(current, max_ammo):
	$Ammo.text = "Ammo: " + str(current) + "/" + str(max_ammo)

func _on_player_hit():
	damage_flash.color = Color(1, 0, 0, 0.3)
	var tween = create_tween()
	tween.tween_property(damage_flash, "color:a", 0.0, 0.25)

func _on_enemy_hit():
	hitmarker.modulate = Color(1, 1, 1, 1)
	hitmarker.scale = Vector2(0.9, 0.9)
	var tween = create_tween()
	tween.tween_property(hitmarker, "scale", Vector2(1.05, 1.05), 0.08).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_property(hitmarker, "modulate:a", 0.0, 0.18)
