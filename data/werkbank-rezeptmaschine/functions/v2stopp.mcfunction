# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZWeRezM.2Rezept

# Alle Rezept-Gegenstände werden wieder entfernt.
clear @a #werkbank-rezeptmaschine:v2rezepte{EigWeRezM.2Alle:true}

# Die Truhe mit den Rezepten wird entfernt
setblock ~ ~1 ~1 minecraft:air replace

# Alle Truhen unter den Rahmen werden entfernt.
execute at @e[type=minecraft:item_frame,tag=EtiWeRezM.2Alle] if block ~ ~-1 ~ minecraft:chest run setblock ~ ~-1 ~ minecraft:air replace

# Alle Gegenstände die für die Rezepte genutzt wurden und auf dem Boden liegen erhalten ein Etikett.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigWeRezM.2Alle:true} } }] add EtiWeRezM.2Alle

# Alle Objekte mit den Etikett werden entfernt.
kill @e[tag=EtiWeRezM.2Alle]
