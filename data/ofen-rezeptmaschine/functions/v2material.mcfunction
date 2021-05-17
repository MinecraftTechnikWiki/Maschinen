# Es wird auf das entsprechende Material getestet und nur dann bekommt der Rahmen die entsprechende Nummer zugewiesen.
execute store success score @s PZOfRezM.2Mat if data block ~ ~ ~ {Items:[{Slot:0b,id:"minecraft:iron_door"}]}
execute if entity @s[scores={PZOfRezM.2Mat=0}] if data block ~ ~ ~ {Items:[{Slot:0b,id:"minecraft:basalt"}]} run scoreboard players set @s PZOfRezM.2Mat 2
execute if entity @s[scores={PZOfRezM.2Mat=0}] if data block ~ ~ ~ {Items:[{Slot:0b,id:"minecraft:diamond_block"}]} unless data block ~ ~ ~ {Items:[{Slot:0b,Count:1b}]} run scoreboard players set @s PZOfRezM.2Mat 3
