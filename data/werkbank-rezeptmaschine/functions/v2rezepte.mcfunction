# Es wird ein Etikett vergeben um zu speichern, dass das Rezept gefunden wurde.
tag @s add EtiWeRezM.2Rezept

# Für das Rezept1 wird der Ziel-Gegenstand in die Truhe hinzugefügt.
execute if entity @s[scores={PZWeRezM.2Rezept=1}] run data modify block ~ ~ ~ Items append value {Slot:15b,id:"minecraft:golden_horse_armor",count:1,components:{"minecraft:custom_data":{EigWeRezM.2Alle:true},"minecraft:lore":['"Rezept-Gegenstand"'] } }

# Für das Rezept2 wird der Ziel-Gegenstand in die Truhe hinzugefügt.
execute if entity @s[scores={PZWeRezM.2Rezept=2}] run data modify block ~ ~ ~ Items append value {Slot:15b,id:"minecraft:emerald_block",count:1,components:{"minecraft:custom_data":{EigWeRezM.2Alle:true,EigWeRezM.2BlockBlock:true},"minecraft:lore":['"Rezept-Gegenstand"'],"minecraft:enchantment_glint_override":true} }

# Für das Rezept3 wird der Ziel-Gegenstand in die Truhe hinzugefügt.
execute if entity @s[scores={PZWeRezM.2Rezept=3}] run data modify block ~ ~ ~ Items append value {Slot:15b,id:"minecraft:emerald_block",count:9,components:{"minecraft:custom_data":{EigWeRezM.2Alle:true},"minecraft:lore":['"Rezept-Gegenstand"'] } }
