# Das Punkte-Ziel wird entfernt.
scoreboard objectives remove PZBrRezM.1Fort

# Alle Gegenstände die für die Rezeptmaschine benötigt wurden, werden entfernt. Ebenso die Brauprodukte davon.
clear @a *[minecraft:custom_data~{EigBrRezM.1Alle:true}]
clear @a[distance=..15] minecraft:lingering_potion 64
clear @a[distance=..15] minecraft:splash_potion 64
clear @a[distance=..15] minecraft:potion 64
clear @a[distance=..15] minecraft:glass_bottle 3

# Der Braustand und alle anderen unter Rahmen werden entfernt.
setblock ~ ~1 ~1 minecraft:air replace
execute at @e[type=minecraft:item_frame,tag=EtiBrRezM.1Alle] if block ~ ~-1 ~ minecraft:brewing_stand run setblock ~ ~-1 ~ minecraft:air replace

# Alle gedroppten Braugegenstände und Rahmen werden gelöscht.
execute as @e[type=minecraft:item] if items entity @s contents *[minecraft:custom_data~{EigBrRezM.1Alle:true}] run kill @s
kill @e[tag=EtiBrRezM.1Alle]
