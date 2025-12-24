# Wenn ein Rahmen einen Braustand besitzt und unter ihm ein nach oben zeigender Spender steht, werden dem Rahmen drei Etiketten gegeben.
execute as @e[type=minecraft:item_frame,tag=!EtiBrRezM.2Spender,nbt={Facing:1b,Item:{id:"minecraft:brewing_stand"} }] at @s if block ~ ~-1 ~ minecraft:dropper[facing=up]{Items:[]} run data merge entity @s {Tags:["EtiBrRezM.2Alle","EtiBrRezM.2Spender","EtiBrRezM.2Werte"]}

# Wenn der Rahmen noch das entsprechende Etikett besitzt, werden die Dauer und der Fortschritt auf null gesetzt und anschließend wird das Etikett entfernt.
execute as @e[type=minecraft:item_frame,tag=EtiBrRezM.2Werte] run scoreboard players operation @s PZBrRezM.2Dau = @s PZBrRezM.2Fort
tag @e[type=minecraft:item_frame,tag=EtiBrRezM.2Werte] remove EtiBrRezM.2Werte

# Falls unter dem Rahmen kein Spender ist, wird er entfernt.
execute as @e[type=minecraft:item_frame,tag=EtiBrRezM.2Spender] at @s unless block ~ ~-1 ~ minecraft:dropper[facing=up] run kill @s

# Vom Rahmen aus, wird die Menü-Funktion aufgerufen.
execute as @e[type=minecraft:item_frame,tag=EtiBrRezM.2Spender] at @s positioned ~ ~-1 ~ run function braustand-rezeptmaschine:v2menu
