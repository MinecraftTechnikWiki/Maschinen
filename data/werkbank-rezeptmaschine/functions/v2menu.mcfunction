# In der Truhe befinden sich scharze Glasscheiben, welche die nicht benötigten Slots belegen, falls man diese genommen hat, werden sie aus dem Inventar gelöscht und falls man sie gedroppt hat, werden sie als Drops in der Welt gelöscht.
clear @a[distance=..5] minecraft:black_stained_glass_pane{EigWeRezM.2Menu:true}
kill @e[distance=..2,type=minecraft:item,nbt={Item:{tag:{EigWeRezM.2Menu:true} } },sort=nearest]

# Bevor die Anzahl der belegten Slots ausgelesen und in eine Variable geschrieben wird, müssen erst alle schwarzen Glasscheiben entfernt werden. Danach erfolgt eine Prüfung ob mindestens ein Slot belegt wurde und nur dann wird die Rezeptblock-Funktion geladen.
data remove block ~ ~ ~ Items[{tag:{EigWeRezM.2Menu:true} }]
execute store result score VarWeRezM.2Slots PZWeRezM.2Rezept run data get block ~ ~ ~ Items
execute if score VarWeRezM.2Slots PZWeRezM.2Rezept matches 1.. run function werkbank-rezeptmaschine:v2rezeptblock

# Alle Glasscheiben werden anschließend wieder an die entsprechende Slot-Position gesetzt.
replaceitem block ~ ~ ~ container.0 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }

replaceitem block ~ ~ ~ container.4 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
replaceitem block ~ ~ ~ container.5 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
replaceitem block ~ ~ ~ container.6 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
replaceitem block ~ ~ ~ container.7 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
replaceitem block ~ ~ ~ container.8 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
replaceitem block ~ ~ ~ container.9 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }

replaceitem block ~ ~ ~ container.13 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
replaceitem block ~ ~ ~ container.14 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }

replaceitem block ~ ~ ~ container.16 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
replaceitem block ~ ~ ~ container.17 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
replaceitem block ~ ~ ~ container.18 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }

replaceitem block ~ ~ ~ container.22 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
replaceitem block ~ ~ ~ container.23 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
replaceitem block ~ ~ ~ container.24 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
replaceitem block ~ ~ ~ container.25 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
replaceitem block ~ ~ ~ container.26 minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
