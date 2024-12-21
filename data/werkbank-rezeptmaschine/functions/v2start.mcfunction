# Es wird ein Punkte-Ziel erstellt, dass für die Rezeptnummern genutzt wird.
scoreboard objectives add PZWeRezM.2Rezept dummy ["Werkbank-Rezeptmaschine.2: ",{"text":"Rezepte","bold":true}]

# Den Spielern wird eine Truhe, ein Rahmen und eine Werkbank gegeben, diese müssen aufgebaut werden, damit die Truhe die simulierte Werkbank ergeben.
give @a[distance=..15] minecraft:chest[minecraft:lore=['"Platziere die Truhe,"','"platziere den Rahmen darauf"','"und lege in diesen die Werkbank."'],minecraft:custom_data={EigWeRezM.2Alle:true}] 1
give @a[distance=..15] minecraft:item_frame[minecraft:lore=['"Platziere die Truhe,"','"platziere den Rahmen darauf"','"und lege in diesen die Werkbank."'],minecraft:custom_data={EigWeRezM.2Alle:true}] 1
give @a[distance=..15] minecraft:crafting_table[minecraft:lore=['"Platziere die Truhe,"','"platziere den Rahmen darauf"','"und lege in diesen die Werkbank."'],minecraft:custom_data={EigWeRezM.2Alle:true}] 1

# Es werden die Materialien gegeben, die für die Rezepte benötigt werden.
give @a[distance=..15] minecraft:red_wool[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigWeRezM.2Alle:true}] 64
give @a[distance=..15] minecraft:gold_ingot[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigWeRezM.2Alle:true}] 64
give @a[distance=..15] minecraft:emerald_block[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigWeRezM.2Alle:true}] 64

# Damit man weiss wie die Rezepte aussehen, werden sie in einer Truhe angezeigt.
setblock ~ ~1 ~ minecraft:chest[facing=south]{Items:[{Slot:2b,id:"minecraft:gold_ingot",count:1},{Slot:3b,id:"minecraft:emerald_block",count:1},{Slot:4b,id:"minecraft:emerald_block",count:1},{Slot:5b,id:"minecraft:emerald_block",count:1},{Slot:9b,id:"minecraft:gold_ingot",count:1},{Slot:10b,id:"minecraft:red_wool",count:1},{Slot:11b,id:"minecraft:gold_ingot",count:1},{Slot:12b,id:"minecraft:emerald_block",count:1},{Slot:13b,id:"minecraft:emerald_block",count:1},{Slot:14b,id:"minecraft:emerald_block",count:1},{Slot:16b,id:"minecraft:emerald_block",count:1,components:{"minecraft:custom_data":{EigWeRezM.2BlockBlock:true},"minecraft:enchantment_glint_override":true} },{Slot:18b,id:"minecraft:gold_ingot",count:1},{Slot:19b,id:"minecraft:gold_ingot",count:1},{Slot:20b,id:"minecraft:gold_ingot",count:1},{Slot:21b,id:"minecraft:emerald_block",count:1},{Slot:22b,id:"minecraft:emerald_block",count:1},{Slot:23b,id:"minecraft:emerald_block",count:1}]} replace
