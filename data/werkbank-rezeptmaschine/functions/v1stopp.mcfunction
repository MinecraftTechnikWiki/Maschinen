# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZWeRezM.1Rezept

# Alle Gegenstände für die Rezepte werden entfernt.
clear @a *[minecraft:custom_data~{EigWeRezM.1Alle:true}]

# Die Truhe, die die Rezepte anzeigt, wird entfernt.
setblock ~ ~1 ~1 minecraft:air replace

# Von der Position der Rahmen die auf einem Spender sitzen, wird der Spender darunter entfernt.
execute at @e[type=minecraft:item_frame,tag=EtiWeRezM.1Alle] if block ~ ~-1 ~ minecraft:dropper run setblock ~ ~-1 ~ minecraft:air replace

# Gegenstände die auf den Boden geworfen wurden, werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigWeRezM.1Alle:true}] run kill @s

# Alle Objekte mit dem entsprechenden Etikett werden entfernt.
kill @e[tag=EtiWeRezM.1Alle]
