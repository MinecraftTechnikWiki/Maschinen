# Wenn Rezept1 erfüllt ist, wird der Inhalt des Spenders durch den Ziel-Gegenstand ersetzt.
execute if entity @s[scores={PZWeRezM.1Rezept=1}] run data merge block ~ ~ ~ {Items:[{Slot:4b,id:"minecraft:totem_of_undying",Count:2b,tag:{EigWeRezM.1Alle:true,display:{Lore:['"Rezept-Gegenstand"'] } } } ] }

# Wenn Rezept2 erfüllt ist, wird der Inhalt des Spenders durch den Ziel-Gegenstand ersetzt.
execute if entity @s[scores={PZWeRezM.1Rezept=2}] run data merge block ~ ~ ~ {Items:[{Slot:4b,id:"minecraft:skeleton_spawn_egg",Count:3b,tag:{EigWeRezM.1Alle:true,display:{Lore:['"Rezept-Gegenstand"'] },EntityTag:{Tags:["EtiWeRezM.1Alle"],DeathLootTable:"minecraft:empty"} } } ] }

# Wenn Rezept3 erfüllt ist, wird der Inhalt des Spenders durch den Ziel-Gegenstand ersetzt.
execute if entity @s[scores={PZWeRezM.1Rezept=3}] run data merge block ~ ~ ~ {Items:[{Slot:4b,id:"minecraft:netherite_sword",Count:1b,tag:{EigWeRezM.1Alle:true,display:{Lore:['"Rezept-Gegenstand"']},Enchantments:[{id:"minecraft:sharpness",lvl:5s} ] } } ] }

# Damit man akustisch mitbekommt, dass der Gegenstand erfolgreich hergestellt werden konnte, wird ein Amboss-Geräusch abgespielt.
playsound minecraft:block.anvil.use master @a[distance=..15] ~ ~ ~ 1 1 0.1
