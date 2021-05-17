# Es wird ausgelesen, wie viele Slots im Spender belegt sind und die Anzahl wird in eine Variable gespeichert.
execute store result score VarWeRezM.1Slots PZWeRezM.1Rezept run data get block ~ ~ ~ Items

# Wenn fünf Slots belegt sind, wird geprüft ob das Rezept1 erfüllt ist.
execute if score VarWeRezM.1Slots PZWeRezM.1Rezept matches 5 if data block ~ ~ ~ {Items:[{Slot:1b,id:"minecraft:golden_helmet",Count:1b,tag:{Damage:0} },{Slot:3b,id:"minecraft:gold_ingot",Count:1b},{Slot:4b,id:"minecraft:emerald",Count:3b},{Slot:5b,id:"minecraft:gold_ingot",Count:1b},{Slot:7b,id:"minecraft:gold_ingot",Count:2b}]} run scoreboard players set @s PZWeRezM.1Rezept 1

# Wenn sechs Slots belegt sind, wird geprüft ob das Rezept2 erfüllt ist.
execute if entity @s[scores={PZWeRezM.1Rezept=0}] if score VarWeRezM.1Slots PZWeRezM.1Rezept matches 6 if data block ~ ~ ~ {Items:[{Slot:0b,id:"minecraft:bone",Count:2b},{Slot:1b,id:"minecraft:skeleton_skull",Count:1b},{Slot:2b,id:"minecraft:bone",Count:2b},{Slot:4b,id:"minecraft:bone_block",Count:1b},{Slot:6b,id:"minecraft:bone",Count:2b},{Slot:8b,id:"minecraft:bone",Count:2b}]} run scoreboard players set @s PZWeRezM.1Rezept 2

# Wenn fünf Slots belegt sind, wird geprüft ob das Rezept3 erfüllt ist.
execute if entity @s[scores={PZWeRezM.1Rezept=0}] if score VarWeRezM.1Slots PZWeRezM.1Rezept matches 5 if data block ~ ~ ~ {Items:[{Slot:1b,id:"minecraft:gold_ingot",Count:1b},{Slot:3b,id:"minecraft:potion",Count:1b,tag:{Potion:"minecraft:strength"} },{Slot:4b,id:"minecraft:diamond_sword",Count:1b,tag:{Damage:0} },{Slot:5b,id:"minecraft:dragon_breath",Count:3b},{Slot:7b,id:"minecraft:gold_ingot",Count:1b}]} run scoreboard players set @s PZWeRezM.1Rezept 3

# Nur wenn eines der Rezepte tatsächlich erfüllt ist, wird die Rezepte-Funktion geladen.
execute if entity @s[scores={PZWeRezM.1Rezept=1..}] run function werkbank-rezeptmaschine:v1rezepte
