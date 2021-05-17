# Jede Zutat setzt eine eigenen Wert, hierbei wird von eins aufwärts die Nummer vergeben.
execute store success score @s PZBrRezM.2Zut if data block ~ ~ ~ {Items:[{Slot:2b,id:"minecraft:fermented_spider_eye"}]}
execute if entity @s[scores={PZBrRezM.2Zut=0}] if data block ~ ~ ~ {Items:[{Slot:2b,id:"minecraft:gunpowder"}]} run scoreboard players set @s PZBrRezM.2Zut 2
execute if entity @s[scores={PZBrRezM.2Zut=0}] if data block ~ ~ ~ {Items:[{Slot:2b,id:"minecraft:dragon_breath"}]} run scoreboard players set @s PZBrRezM.2Zut 3
