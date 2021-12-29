# In der Truhe befinden sich scharze Glasscheiben, welche die nicht benötigten Slots belegen, falls man diese genommen hat, werden sie aus dem Inventar gelöscht und falls man sie gedroppt hat, werden sie als Drops in der Welt gelöscht.
clear @a[distance=..5] minecraft:black_stained_glass_pane{EigWeRezM.2Menu:true}
kill @e[distance=..2,type=minecraft:item,nbt={Item:{tag:{EigWeRezM.2Menu:true} } },sort=nearest]

# Bevor die Anzahl der belegten Slots ausgelesen und in eine Variable geschrieben wird, müssen erst alle schwarzen Glasscheiben entfernt werden. Danach erfolgt eine Prüfung ob mindestens ein Slot belegt wurde und nur dann wird die Rezeptblock-Funktion geladen.
data remove block ~ ~ ~ Items[{tag:{EigWeRezM.2Menu:true} }]
execute store result score VarWeRezM.2Slots PZWeRezM.2Rezept run data get block ~ ~ ~ Items
execute if score VarWeRezM.2Slots PZWeRezM.2Rezept matches 1.. run function werkbank-rezeptmaschine:v2rezeptblock

# Alle Glasscheiben werden anschließend wieder an die entsprechende Slot-Position gesetzt.
item replace block ~ ~ ~ container.0 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }

item replace block ~ ~ ~ container.4 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
item replace block ~ ~ ~ container.5 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
item replace block ~ ~ ~ container.6 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
item replace block ~ ~ ~ container.7 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
item replace block ~ ~ ~ container.8 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
item replace block ~ ~ ~ container.9 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }

item replace block ~ ~ ~ container.13 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
item replace block ~ ~ ~ container.14 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }

item replace block ~ ~ ~ container.16 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
item replace block ~ ~ ~ container.17 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
item replace block ~ ~ ~ container.18 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }

item replace block ~ ~ ~ container.22 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
item replace block ~ ~ ~ container.23 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
item replace block ~ ~ ~ container.24 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
item replace block ~ ~ ~ container.25 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
item replace block ~ ~ ~ container.26 with minecraft:black_stained_glass_pane{EigWeRezM.2Alle:true,EigWeRezM.2Menu:true,display:{Name:'{"text":""}'} }
