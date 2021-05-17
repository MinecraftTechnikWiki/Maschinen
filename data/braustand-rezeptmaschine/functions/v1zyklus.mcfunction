# Es wird geprüft ob ein Rahmen einen Braustand in sich trägt und unter sich ein Braustand befindet, nur dann bekommt er die Etiketten.
execute as @e[type=minecraft:item_frame,tag=!EtiBrRezM.1Rezeptblock,nbt={Facing:1b,Item:{id:"minecraft:brewing_stand"} }] at @s if block ~ ~-1 ~ minecraft:brewing_stand{Items:[]} run data merge entity @s {Tags:["EtiBrRezM.1Alle","EtiBrRezM.1Rezeptblock"]}

# Vom Rahmen aus, wird geprüft ob sich kein Braustand unter ihm befindet, das Ergebnis der Prüfung wird mit eins oder null in seinem Punktestand gespeichert.
execute as @e[type=minecraft:item_frame,tag=EtiBrRezM.1Rezeptblock] at @s store success score @s PZBrRezM.1Fort unless block ~ ~-1 ~ minecraft:brewing_stand

# Wenn unter dem Rahmen kein Braustand mehr ist, wird dieser gelöscht.
kill @e[type=minecraft:item_frame,tag=EtiBrRezM.1Rezeptblock,scores={PZBrRezM.1Fort=1}]

# Wenn unter dem Rahmen ein Braustand ist, wird die Rezeptblock-Funktion unter ihm ausgeführt.
execute as @e[type=minecraft:item_frame,tag=EtiBrRezM.1Rezeptblock,scores={PZBrRezM.1Fort=0}] at @s if entity @p[distance=..5] positioned ~ ~-1 ~ run function braustand-rezeptmaschine:v1rezeptblock
