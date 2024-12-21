# Falls der Spieler Gegenstände aus dem Spender-Ofen-Menü gedroppt hat oder ins Inventar geholt hat, werden diese gelöscht.
clear @a[distance=..5] *[minecraft:custom_data~{EigOfRezM.2Menu:true}]
kill @e[distance=..2,type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{EigOfRezM.2Menu:true} } } },sort=nearest]

# Bevor die Anzahl der belegten Slots ausgelesen werden kann, werden alle Menü-Gegenstände entfernt.
data remove block ~ ~ ~ Items[{components:{"minecraft:custom_data":{EigOfRezM.2Menu:true} } }]
execute store result score VarOfRezM.2Slots PZOfRezM.2Fort run data get block ~ ~ ~ Items

# Die schwarzen Glasscheiben markieren die gesperrten Slots.
item replace block ~ ~ ~ container.1 with minecraft:black_stained_glass_pane
item replace block ~ ~ ~ container.2 with minecraft:black_stained_glass_pane

item replace block ~ ~ ~ container.7 with minecraft:black_stained_glass_pane
item replace block ~ ~ ~ container.8 with minecraft:black_stained_glass_pane

data modify block ~ ~ ~ Items[{id:"minecraft:black_stained_glass_pane"}].components merge value {"minecraft:custom_data":{EigOfRezM.2Alle:true,EigOfRezM.2Menu:true},"minecraft:custom_name":'{"text":""}' }

# Die rote Glasscheibe, zeigt mit ihrer Stapelzahl die im späteren Verlauf variert die Brenndauer an.
item replace block ~ ~ ~ container.3 with minecraft:red_stained_glass_pane[minecraft:custom_name='{"text":"Dauer","color":"red","bold":true}',minecraft:custom_data={EigOfRezM.2Alle:true,EigOfRezM.2Menu:true}]

# Die grüne Glasscheibe zeigt mit ihrer Stapelzahl den Erhitzungsfortschritt an.
item replace block ~ ~ ~ container.4 with minecraft:green_stained_glass_pane[minecraft:custom_name='{"text":"Fortschritt","color":"green","bold":true}',minecraft:custom_data={EigOfRezM.2Alle:true,EigOfRezM.2Menu:true}]

# Wenn mindestens ein Slot von den nicht gesperrten Slots belegt ist, wird geprüft ob der untere Slot belegt ist und nur dann erhält der Rahmen ein Etikett. Falls die Brenndauer mindestens noch bei eins liegt, erhält er ebenfalls das Etikett. Anschließend wird der Wert vom Rahmen in eine Variable gespeichert.
execute if score VarOfRezM.2Slots PZOfRezM.2Fort matches 1.. if data block ~ ~ ~ Items[{Slot:6b}] run tag @s add EtiOfRezM.2Material
execute if score VarOfRezM.2Slots PZOfRezM.2Fort matches 1.. run tag @s[tag=!EtiOfRezM.2Material,scores={PZOfRezM.2Dau=1..}] add EtiOfRezM.2Material
scoreboard players operation VarOfRezM.2Material PZOfRezM.2Mat = @s PZOfRezM.2Mat

# Falls der Rahmen das Etikett besitzt, wird die Material-Funktion geladen.
execute if entity @s[tag=EtiOfRezM.2Material] run function ofen-rezeptmaschine:v2material

# Wenn ein bestimmtes Material im Ofen liegt, aber diese nicht mehr mit der aktuellen Material-Nummer übereinstimmt, wird ein entsprechendes Etikett vergeben. Das Etikett fürs Material wird dann entfernt und das Etikett für das andere Material auch, falls im Ausgabe-Slot kein Gegenstand mehr liegt.
execute if score VarOfRezM.2Material PZOfRezM.2Mat matches 1.. unless score VarOfRezM.2Material PZOfRezM.2Mat = @s PZOfRezM.2Mat run tag @s add EtiOfRezM.2AnderesMaterial
tag @s[tag=EtiOfRezM.2Material,tag=EtiOfRezM.2AnderesMaterial] remove EtiOfRezM.2Material
execute if entity @s[tag=EtiOfRezM.2AnderesMaterial] unless data block ~ ~ ~ Items[{Slot:5b}] run tag @s remove EtiOfRezM.2AnderesMaterial

# Wenn Slots belegt sind und entsprechendes Material vorliegt, wird die Rezeptblock-Funktion aufgerufen, ansonsten wird der Erhitzungsfortschritt auf null zurück gesetzt.
execute if score VarOfRezM.2Slots PZOfRezM.2Fort matches 1.. if entity @s[tag=EtiOfRezM.2Material,scores={PZOfRezM.2Mat=1..}] run function ofen-rezeptmaschine:v2rezeptblock
execute if entity @s[tag=!EtiOfRezM.2Material] run scoreboard players set @s PZOfRezM.2Fort 0

# Das Etikett wird bei jedem Durchlauf erneut vergeben, weswegen es wieder gelöscht wird.
tag @s[tag=EtiOfRezM.2Material] remove EtiOfRezM.2Material
