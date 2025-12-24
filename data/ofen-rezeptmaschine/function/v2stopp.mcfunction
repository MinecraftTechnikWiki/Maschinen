# Die drei Punkte-Ziele werden gelöscht.
scoreboard objectives remove PZOfRezM.2Fort
scoreboard objectives remove PZOfRezM.2Dau
scoreboard objectives remove PZOfRezM.2Mat

# Alle Gegenstände die für die Rezeptmaschine benötigt wurden, werden entfernt. Ebenso die Schmelzprodukte davon.
clear @a *[minecraft:custom_data~{EigOfRezM.2Alle:true}]
clear @a[distance=..15] minecraft:iron_trapdoor 64
clear @a[distance=..15] minecraft:blackstone 64
clear @a[distance=..15] minecraft:ancient_debris 64
clear @a[distance=..15] minecraft:bucket 3

# Damit der Spender-Ofen nicht droppt, wenn er entfernt wird, werden die Gegenstände zuvor gelöscht.
execute at @e[type=minecraft:item_frame,tag=EtiOfRezM.2Spender] run data remove block ~ ~-1 ~ Items
execute at @e[type=minecraft:item_frame,tag=EtiOfRezM.2Spender] if block ~ ~-1 ~ minecraft:dropper run setblock ~ ~-1 ~ minecraft:air replace

# Gedroppte Gegenstände erhalten das Etikett und alle Objekte mit diesem Etikett werden entfernt.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigOfRezM.2Alle:true}] run kill @s
kill @e[tag=EtiOfRezM.2Alle]
