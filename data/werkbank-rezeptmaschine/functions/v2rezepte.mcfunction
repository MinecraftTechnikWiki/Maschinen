# Es wird ein Etikett vergeben um zu speichern, dass das Rezept gefunden wurde.
tag @s add EtiWeRezM.2Rezept

# Für das Rezept1 wird der Ziel-Gegenstand in die Truhe hinzugefügt.
execute if entity @s[scores={PZWeRezM.2Rezept=1}] run data modify block ~ ~ ~ Items append value {Slot:15b,id:"minecraft:golden_horse_armor",Count:1b,tag:{EigWeRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"'] } } }

# Für das Rezept2 wird der Ziel-Gegenstand in die Truhe hinzugefügt.
execute if entity @s[scores={PZWeRezM.2Rezept=2}] run data modify block ~ ~ ~ Items append value {Slot:15b,id:"minecraft:emerald_block",Count:1b,tag:{EigWeRezM.2Alle:true,EigWeRezM.2BlockBlock:true,display:{Lore:['"Rezept-Gegenstand"'] },Enchantments:[{id:-1} ] } }

# Für das Rezept3 wird der Ziel-Gegenstand in die Truhe hinzugefügt.
execute if entity @s[scores={PZWeRezM.2Rezept=3}] run data modify block ~ ~ ~ Items append value {Slot:15b,id:"minecraft:emerald_block",Count:9b,tag:{EigWeRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"'] } } }
