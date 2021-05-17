# Von der Position von Spielern wird in jeweils deren Umkreis von fünf Metern geprüft, ob sich ein Rahmen dort befindet. Von diesem aus wird geprüft ob unter diesem sich ein leerer Spender der nach oben schaut befindet. Nur dann erhält der Rahmen zwei Etiketten.
execute at @a as @e[distance=..5,type=minecraft:item_frame,tag=!EtiWeRezM.1Spender,nbt={Facing:1b,Item:{id:"minecraft:crafting_table"} }] at @s if block ~ ~-1 ~ minecraft:dropper[facing=up]{Items:[]} run data merge entity @s {Tags:["EtiWeRezM.1Alle","EtiWeRezM.1Spender"]}

# Von der Position der Spieler aus wird geprüft ob sich ein Rahmen mit Etikett dort befindet. Von diesem aus wird geprüft ob sich noch der Spender unter diesen befindet. Das Ergbnis dieses Tests wird als Wert im Rahmen gespeichert. Wenn der Spender noch dort war, besitzt der Rahmen den Wert null.
execute at @a as @e[distance=..5,type=minecraft:item_frame,tag=EtiWeRezM.1Spender,sort=nearest,limit=1] store success score @s PZWeRezM.1Rezept at @s unless block ~ ~-1 ~ minecraft:dropper[facing=up]

# Wenn sich kein Spender mehr unter dem Rahmen befindet, wird der Rahmen gelöscht.
execute at @a run kill @e[distance=..5,type=minecraft:item_frame,tag=EtiWeRezM.1Spender,scores={PZWeRezM.1Rezept=1},sort=nearest,limit=1]

# Wenn unter dem Rahmen noch ein Spender exisitiert, wird von dessen Position aus geprüft ob sich mindestens ein Spieler in der Nähe ist und nur dann wird von der Position des Spenders aus die Rezeptblock-Funktion geladen.
execute as @e[type=minecraft:item_frame,tag=EtiWeRezM.1Spender,scores={PZWeRezM.1Rezept=0}] at @s if entity @p[distance=..5] positioned ~ ~-1 ~ run function werkbank-rezeptmaschine:v1rezeptblock
