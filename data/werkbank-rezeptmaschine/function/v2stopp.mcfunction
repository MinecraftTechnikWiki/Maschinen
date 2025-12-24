# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZWeRezM.2Rezept

# Alle Rezept-Gegenstände werden wieder entfernt.
clear @a *[minecraft:custom_data~{EigWeRezM.2Alle:true}]

# Die Truhe mit den Rezepten wird entfernt
setblock ~ ~1 ~1 minecraft:air replace

# Alle Truhen unter den Rahmen werden entfernt.
execute at @e[type=minecraft:item_frame,tag=EtiWeRezM.2Alle] if block ~ ~-1 ~ minecraft:chest run setblock ~ ~-1 ~ minecraft:air replace

# Alle Gegenstände die für die Rezepte genutzt wurden und auf dem Boden liegen erhalten ein Etikett.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigWeRezM.2Alle:true}] run kill @s

# Alle Objekte mit den Etikett werden entfernt.
kill @e[tag=EtiWeRezM.2Alle]
