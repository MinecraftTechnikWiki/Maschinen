# Es wird ausgelesen, wie viele Slots im Spender belegt sind und die Anzahl wird in eine Variable gespeichert.
execute store result score VarWeRezM.1Slots PZWeRezM.1Rezept run data get block ~ ~ ~ Items

# Wenn fünf Slots belegt sind, wird geprüft ob das Rezept1 erfüllt ist.
execute if score VarWeRezM.1Slots PZWeRezM.1Rezept matches 5 if data block ~ ~ ~ {Items:[{Slot:1b,id:"minecraft:golden_helmet",count:1,components:{"minecraft:damage":0} },{Slot:3b,id:"minecraft:gold_ingot",count:1},{Slot:4b,id:"minecraft:emerald",count:3},{Slot:5b,id:"minecraft:gold_ingot",count:1},{Slot:7b,id:"minecraft:gold_ingot",count:2}]} run scoreboard players set @s PZWeRezM.1Rezept 1

# Wenn sechs Slots belegt sind, wird geprüft ob das Rezept2 erfüllt ist.
execute if entity @s[scores={PZWeRezM.1Rezept=0}] if score VarWeRezM.1Slots PZWeRezM.1Rezept matches 6 if data block ~ ~ ~ {Items:[{Slot:0b,id:"minecraft:bone",count:2},{Slot:1b,id:"minecraft:skeleton_skull",count:1},{Slot:2b,id:"minecraft:bone",count:2},{Slot:4b,id:"minecraft:bone_block",count:1},{Slot:6b,id:"minecraft:bone",count:2},{Slot:8b,id:"minecraft:bone",count:2}]} run scoreboard players set @s PZWeRezM.1Rezept 2

# Wenn fünf Slots belegt sind, wird geprüft ob das Rezept3 erfüllt ist.
execute if entity @s[scores={PZWeRezM.1Rezept=0}] if score VarWeRezM.1Slots PZWeRezM.1Rezept matches 5 if data block ~ ~ ~ {Items:[{Slot:1b,id:"minecraft:gold_ingot",count:1},{Slot:3b,id:"minecraft:potion",count:1,components:{"minecraft:potion_contents":{potion:"minecraft:strength"} } },{Slot:4b,id:"minecraft:diamond_sword",count:1,components:{"minecraft:damage":0} },{Slot:5b,id:"minecraft:dragon_breath",count:3},{Slot:7b,id:"minecraft:gold_ingot",count:1}]} run scoreboard players set @s PZWeRezM.1Rezept 3

# Nur wenn eines der Rezepte tatsächlich erfüllt ist, wird die Rezepte-Funktion geladen.
execute if entity @s[scores={PZWeRezM.1Rezept=1..}] run function werkbank-rezeptmaschine:v1rezepte
