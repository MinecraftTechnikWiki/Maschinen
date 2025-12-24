# Es wird geprüft ob ein Rahmen mit Werkbank drin über einer leeren Einzel-Truhe liegt und nur dann bekommt er ein Etikett.
execute as @e[type=minecraft:item_frame,tag=!EtiWeRezM.2Truhe,nbt={Facing:1b,Item:{id:"minecraft:crafting_table"} }] at @s if block ~ ~-1 ~ minecraft:chest[type=single]{Items:[]} run data merge entity @s {Tags:["EtiWeRezM.2Alle","EtiWeRezM.2Truhe"]}

# Von dem Rahmen aus, wird geprüft ob sich unter ihm keine Truhe mehr befindet und das Ergebnis wird in seinen Punkte-Stand gespeichert.
execute as @e[type=minecraft:item_frame,tag=EtiWeRezM.2Truhe] store success score @s PZWeRezM.2Rezept at @s unless block ~ ~-1 ~ minecraft:chest

# Falls keine Truhe unter ihm war, besitzt er den Wert eins und wird gelöscht.
kill @e[type=minecraft:item_frame,tag=EtiWeRezM.2Truhe,scores={PZWeRezM.2Rezept=1}]

# Die Menü-Funktion wird von allen Rahmen aufgerufen, unter denen sich eine Truhe befindet.
execute as @e[type=minecraft:item_frame,tag=EtiWeRezM.2Truhe,scores={PZWeRezM.2Rezept=0}] at @s positioned ~ ~-1 ~ run function werkbank-rezeptmaschine:v2menu
