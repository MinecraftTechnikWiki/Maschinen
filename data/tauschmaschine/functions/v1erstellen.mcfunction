# Das Etikett wird entfernt.
tag @s remove EtiTausM.1Erstellen

# Je nach Ausrichtung wird der Rüstungsständer in eine der vier Himmelsrichtungen exakt ausgerichtet.
execute if entity @p[y_rotation=-45..44.9] run teleport @s ~ ~ ~0.2 180 0
execute if entity @p[y_rotation=45..134.9] run teleport @s ~-0.2 ~ ~ 270 0
execute if entity @p[y_rotation=135..-134.9] run teleport @s ~ ~ ~-0.2 0 0
execute if entity @p[y_rotation=-135..-44.9] run teleport @s ~0.2 ~ ~ 90 0

# Je nach Ausrichtung wird das Schild entsprechend platziert.
execute if entity @s[y_rotation=-45..44.9] run setblock ~ ~ ~ minecraft:oak_sign[rotation=0]
execute if entity @s[y_rotation=45..134.9] run setblock ~ ~ ~ minecraft:oak_sign[rotation=4]
execute if entity @s[y_rotation=135..-134.9] run setblock ~ ~ ~ minecraft:oak_sign[rotation=8]
execute if entity @s[y_rotation=-135..-44.9] run setblock ~ ~ ~ minecraft:oak_sign[rotation=12]

# Das Schild bekommt Text zugeteilt.
data merge block ~ ~ ~ {is_waxed:true,front_text:{messages:['{"text":"Ware tauschen","bold":true}','{"text":"?x","color":"white","bold":true}','{"text":"","clickEvent":{"action":"run_command","value":"/trigger PZTausM.1Ausl set -1"} }','{"text":"?x","color":"white","bold":true}']} }

# Der Spieler bekommt Infos wie er der Maschine Angebote gibt.
tellraw @p[distance=..5] ["Tauschmaschine.1:\n",{"text":"Nimm eine Ware mit einer bestimmten Stapel-Anzahl in die Hand und rechtsklicke auf das Schild um die Angebote festzulegen.","bold":true}]
