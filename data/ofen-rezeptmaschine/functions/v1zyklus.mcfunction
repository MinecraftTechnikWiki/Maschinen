# Unter einem Rahmen der mit einem Ofen beinhaltet, wird geprüft ob sich dort ein Ofen befindet, der noch leer ist. Nur dann bekommt der Rahmen zwei Etiketten.
execute as @e[type=minecraft:item_frame,tag=!EtiOfRezM.1Ofen,nbt={Facing:1b,Item:{id:"minecraft:furnace"} }] at @s if block ~ ~-1 ~ minecraft:furnace{Items:[]} run data merge entity @s {Tags:["EtiOfRezM.1Alle","EtiOfRezM.1Ofen"]}

# Rahmen mit Etikett speichern in ihrem Punktestand ob kein Ofen mehr unter ihnen ist, falls es so ist bekommen sie den Wert eins.
execute as @e[type=minecraft:item_frame,tag=EtiOfRezM.1Ofen] at @s store success score @s PZOfRezM.1Fort unless block ~ ~-1 ~ minecraft:furnace

# Wenn kein Ofen mehr unter dem Rahmen ist, wird er gelöscht.
kill @e[type=minecraft:item_frame,tag=EtiOfRezM.1Ofen,scores={PZOfRezM.1Fort=1}]

# Von der Position des Rahmens aus, wird die Rezeptblock-Funktion geladen.
execute as @e[type=minecraft:item_frame,tag=EtiOfRezM.1Ofen,scores={PZOfRezM.1Fort=0}] at @s positioned ~ ~-1 ~ run function ofen-rezeptmaschine:v1rezeptblock
