# Das Punkte-Ziel für die Nummerierung der Rezepte wird erstellt.
scoreboard objectives add PZWeRezM.1Rezept dummy ["Werkbank-Rezeptmaschine.1: ",{"text":"Rezepte","bold":true}]

# Den Spielern werden ein Spender, ein Rahmen und eine Werkbank gegeben.
give @a[distance=..15] minecraft:dropper[minecraft:lore=['"Platziere den Spender"','"nach oben blickend,"','"platziere den Rahmen darauf"','"und lege in diesen die Werkbank."'],minecraft:custom_data={EigWeRezM.1Alle:true}] 1
give @a[distance=..15] minecraft:item_frame[minecraft:lore=['"Platziere den Spender"','"nach oben blickend,"','"platziere den Rahmen darauf"','"und lege in diesen die Werkbank."'],minecraft:custom_data={EigWeRezM.1Alle:true}] 1
give @a[distance=..15] minecraft:crafting_table[minecraft:lore=['"Platziere den Spender"','"nach oben blickend,"','"platziere den Rahmen darauf"','"und lege in diesen die Werkbank."'],minecraft:custom_data={EigWeRezM.1Alle:true}] 1

# Für die drei Rezepte werden alle benötigten Gegenstände gegeben.
give @a[distance=..15] minecraft:golden_helmet[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigWeRezM.1Alle:true}] 1
give @a[distance=..15] minecraft:gold_ingot[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigWeRezM.1Alle:true}] 6
give @a[distance=..15] minecraft:emerald[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigWeRezM.1Alle:true}] 3

give @a[distance=..15] minecraft:skeleton_skull[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigWeRezM.1Alle:true}] 1
give @a[distance=..15] minecraft:bone[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigWeRezM.1Alle:true}] 8
give @a[distance=..15] minecraft:bone_block[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigWeRezM.1Alle:true}] 1

give @a[distance=..15] minecraft:diamond_sword[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigWeRezM.1Alle:true}] 1
give @a[distance=..15] minecraft:potion[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigWeRezM.1Alle:true},minecraft:potion_contents={potion:"minecraft:strength"}] 1
give @a[distance=..15] minecraft:dragon_breath[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigWeRezM.1Alle:true}] 3

# Damit Spieler die Rezepte nachschauen können, wird eine Truhe gesetzt, die diese anzeigt.
setblock ~ ~1 ~ minecraft:chest[facing=south]{Items:[{Slot:1b,id:"minecraft:golden_helmet",count:1},{Slot:3b,id:"minecraft:bone",count:2},{Slot:4b,id:"minecraft:skeleton_skull",count:1},{Slot:5b,id:"minecraft:bone",count:2},{Slot:7b,id:"minecraft:gold_ingot",count:1},{Slot:9b,id:"minecraft:gold_ingot",count:1},{Slot:10b,id:"minecraft:emerald",count:3},{Slot:11b,id:"minecraft:gold_ingot",count:1},{Slot:13b,id:"minecraft:bone_block",count:1},{Slot:15b,id:"minecraft:potion",count:1,components:{"minecraft:potion_contents":{potion:"minecraft:strength"} } },{Slot:16b,id:"minecraft:diamond_sword",count:1},{Slot:17b,id:"minecraft:dragon_breath",count:3},{Slot:19b,id:"minecraft:gold_ingot",count:2},{Slot:21b,id:"minecraft:bone",count:2},{Slot:23b,id:"minecraft:bone",count:2},{Slot:25b,id:"minecraft:gold_ingot",count:1}]} replace
