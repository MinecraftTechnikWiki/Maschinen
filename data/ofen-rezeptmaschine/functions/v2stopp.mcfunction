# Die drei Punkte-Ziele werden gelöscht.
scoreboard objectives remove PZOfRezM.2Fort
scoreboard objectives remove PZOfRezM.2Dau
scoreboard objectives remove PZOfRezM.2Mat

# Falls sich bestimmte Gegenstände für den Ofen im Inventar befinden, werden alle Ofen-Gegenstände entfernt.
clear @a[nbt={Inventory:[{tag:{EigOfRezM.2Alle:true} } ] }] #ofen-rezeptmaschine:v2rezepte

# Damit der Spender-Ofen nicht droppt, wenn er entfernt wird, werden die Gegenstände zuvor gelöscht.
execute at @e[type=minecraft:item_frame,tag=EtiOfRezM.2Spender] run data remove block ~ ~-1 ~ Items
execute at @e[type=minecraft:item_frame,tag=EtiOfRezM.2Spender] if block ~ ~-1 ~ minecraft:dropper run setblock ~ ~-1 ~ minecraft:air replace

# Gedroppte Gegenstände erhalten das Etikett und alle Objekte mit diesem Etikett werden entfernt.
tag @e[type=minecraft:item,nbt={Item:{tag:{EigOfRezM.2Alle:true} } }] add EtiOfRezM.2Alle
kill @e[tag=EtiOfRezM.2Alle]
