# Es wird geprüft ob ein Rahmen einen Ofen inne hat und von diesem aus wird geprüft ob sich unter ihm ein leerer Spender nach oben ausgerichtet befindet, nur dann werden die Etiketten vergeben.
execute as @e[type=minecraft:item_frame,tag=!EtiOfRezM.2Spender,nbt={Facing:1b,Item:{id:"minecraft:furnace"} }] at @s if block ~ ~-1 ~ minecraft:dropper[facing=up]{Items:[]} run data merge entity @s {Tags:["EtiOfRezM.2Alle","EtiOfRezM.2Spender","EtiOfRezM.2Werte"]}

# Wenn der Ofen zum ersten mal platziert wurde, erhält der Rahmen für beide seiner Punktestände den Wert null und das Etikett wird entfernt.
execute as @e[type=minecraft:item_frame,tag=EtiOfRezM.2Werte] run scoreboard players operation @s PZOfRezM.2Dau = @s PZOfRezM.2Fort
tag @e[type=minecraft:item_frame,tag=EtiOfRezM.2Werte] remove EtiOfRezM.2Werte

# Wenn unter dem Rahmen kein Spender mehr ist, wird er entfernt.
execute as @e[type=minecraft:item_frame,tag=EtiOfRezM.2Spender] at @s unless block ~ ~-1 ~ minecraft:dropper[facing=up] run kill @s

# Einen Block unter der Position des Rahmens wird die Menü-Funktion aufgerufen.
execute as @e[type=minecraft:item_frame,tag=EtiOfRezM.2Spender] at @s positioned ~ ~-1 ~ run function ofen-rezeptmaschine:v2menu
