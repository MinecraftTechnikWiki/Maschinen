# Es wird ein Punkte-Ziel erstellt, dass für die Rezeptnummern genutzt wird.
scoreboard objectives add PZWeRezM.2Rezept dummy ["Werkbank-Rezeptmaschine.2: ",{"text":"Rezepte","bold":true}]

# Den Spielern wird eine Truhe, ein Rahmen und eine Werkbank gegeben, diese müssen aufgebaut werden, damit die Truhe die simulierte Werkbank ergeben.
give @a[distance=..15] minecraft:chest{EigWeRezM.2Alle:true,display:{Lore:['"Platziere die Truhe,"','"platziere den Rahmen darauf"','"und lege in diesen die Werkbank."']} } 1
give @a[distance=..15] minecraft:item_frame{EigWeRezM.2Alle:true,display:{Lore:['"Platziere die Truhe,"','"platziere den Rahmen darauf"','"und lege in diesen die Werkbank."']} } 1
give @a[distance=..15] minecraft:crafting_table{EigWeRezM.2Alle:true,display:{Lore:['"Platziere die Truhe,"','"platziere den Rahmen darauf"','"und lege in diesen die Werkbank."']} } 1

# Es werden die Materialien gegeben, die für die Rezepte benötigt werden.
give @a[distance=..15] minecraft:red_wool{EigWeRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 64
give @a[distance=..15] minecraft:gold_ingot{EigWeRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 64
give @a[distance=..15] minecraft:emerald_block{EigWeRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 64

# Damit man weiss wie die Rezepte aussehen, werden sie in einer Truhe angezeigt.
setblock ~ ~1 ~ minecraft:chest[facing=south]{Items:[{Slot:2b,id:"minecraft:gold_ingot",Count:1b},{Slot:3b,id:"minecraft:emerald_block",Count:1b},{Slot:4b,id:"minecraft:emerald_block",Count:1b},{Slot:5b,id:"minecraft:emerald_block",Count:1b},{Slot:9b,id:"minecraft:gold_ingot",Count:1b},{Slot:10b,id:"minecraft:red_wool",Count:1b},{Slot:11b,id:"minecraft:gold_ingot",Count:1b},{Slot:12b,id:"minecraft:emerald_block",Count:1b},{Slot:13b,id:"minecraft:emerald_block",Count:1b},{Slot:14b,id:"minecraft:emerald_block",Count:1b},{Slot:16b,id:"minecraft:emerald_block",Count:1b,tag:{EigWeRezM.2BlockBlock:true,Enchantments:[{id:-1} ] } },{Slot:18b,id:"minecraft:gold_ingot",Count:1b},{Slot:19b,id:"minecraft:gold_ingot",Count:1b},{Slot:20b,id:"minecraft:gold_ingot",Count:1b},{Slot:21b,id:"minecraft:emerald_block",Count:1b},{Slot:22b,id:"minecraft:emerald_block",Count:1b},{Slot:23b,id:"minecraft:emerald_block",Count:1b}]} replace
