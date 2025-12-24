# Wenn Rezept1 erfüllt ist, wird der Inhalt des Spenders durch den Ziel-Gegenstand ersetzt.
execute if entity @s[scores={PZWeRezM.1Rezept=1}] run data merge block ~ ~ ~ {Items:[{Slot:4b,id:"minecraft:totem_of_undying",count:2,components:{"minecraft:custom_data":{EigWeRezM.1Alle:true},"minecraft:lore":['"Rezept-Gegenstand"'] } } ] }

# Wenn Rezept2 erfüllt ist, wird der Inhalt des Spenders durch den Ziel-Gegenstand ersetzt.
execute if entity @s[scores={PZWeRezM.1Rezept=2}] run data merge block ~ ~ ~ {Items:[{Slot:4b,id:"minecraft:skeleton_spawn_egg",count:3,components:{"minecraft:custom_data":{EigWeRezM.1Alle:true},"minecraft:lore":['"Rezept-Gegenstand"'],"minecraft:entity_data":{"minecraft:ustom_data":{Tags:["EtiWeRezM.1Alle"],DeathLootTable:"minecraft:empty"} } } } ] }

# Wenn Rezept3 erfüllt ist, wird der Inhalt des Spenders durch den Ziel-Gegenstand ersetzt.
execute if entity @s[scores={PZWeRezM.1Rezept=3}] run data merge block ~ ~ ~ {Items:[{Slot:4b,id:"minecraft:netherite_sword",count:1,components:{"minecraft:custom_data":{EigWeRezM.1Alle:true},"minecraft:lore":['"Rezept-Gegenstand"'],"minecraft:enchantments":{"minecraft:sharpness":5} } } ] }

# Damit man akustisch mitbekommt, dass der Gegenstand erfolgreich hergestellt werden konnte, wird ein Amboss-Geräusch abgespielt.
playsound minecraft:block.anvil.use master @a[distance=..15] ~ ~ ~ 1 1 0.1
