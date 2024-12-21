# Falls der Spieler die Glasscheiben gedroppt oder ins Inventar geholt hat, werden sie gelöscht.
clear @a[distance=..5] *[minecraft:custom_data~{EigBrRezM.2Menu:true}]
kill @e[distance=..2,type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{EigBrRezM.2Menu:true} } } },sort=nearest]

# Um die tatsächlich belegten Slots zu zählen, werden alle anderen Slots freigeräumt. Die Anzahl der belegten Slot wird in eine Variable gespeichert.
data remove block ~ ~ ~ Items[{components:{"minecraft:custom_data":{EigBrRezM.2Menu:true} } }]
execute store result score VarBrRezM.2Slots PZBrRezM.2Fort run data get block ~ ~ ~ Items

# Die gesperrten Slots werden schwarzen Glasscheiben aufgefüllt.
item replace block ~ ~ ~ container.1 with minecraft:black_stained_glass_pane
item replace block ~ ~ ~ container.5 with minecraft:black_stained_glass_pane

data modify block ~ ~ ~ Items[{id:"minecraft:black_stained_glass_pane"}].components merge value {"minecraft:custom_data":{EigBrRezM.2Alle:true,EigBrRezM.2Menu:true},"minecraft:custom_name":'{"text":""}'}

# Die rote Glasscheibe gibt durch ihre Stapelzahl an, wie weit die Braudauer ist.
item replace block ~ ~ ~ container.3 with minecraft:red_stained_glass_pane[minecraft:custom_name='{"text":"Dauer","color":"red","bold":true}',minecraft:custom_data={EigBrRezM.2Alle:true,EigBrRezM.2Menu:true}]

# Die grüne Glasscheibe zeigt durch ihre Stapelzahl wie weit der Fortschritt des Brauvorgangs ist.
item replace block ~ ~ ~ container.4 with minecraft:green_stained_glass_pane[minecraft:custom_name='{"text":"Fortschritt","color":"green","bold":true}',minecraft:custom_data={EigBrRezM.2Alle:true,EigBrRezM.2Menu:true}]

# Wenn mindestens ein Slot belegt ist, wird die Inventar-Funktion aufgerufen.
execute if score VarBrRezM.2Slots PZBrRezM.2Fort matches 1.. run function braustand-rezeptmaschine:v2inventar
