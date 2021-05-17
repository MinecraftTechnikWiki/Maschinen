# Das Punkte-Ziel für die Nummerierung der Rezepte wird erstellt.
scoreboard objectives add PZWeRezM.1Rezept dummy ["Werkbank-Rezeptmaschine.1: ",{"text":"Rezepte","bold":true}]

# Den Spielern werden ein Spender, ein Rahmen und eine Werkbank gegeben.
give @a[distance=..15] minecraft:dropper{EigWeRezM.1Alle:true,display:{Lore:['"Platziere den Spender"','"nach oben blickend,"','"platziere den Rahmen darauf"','"und lege in diesen die Werkbank."']} } 1
give @a[distance=..15] minecraft:item_frame{EigWeRezM.1Alle:true,display:{Lore:['"Platziere den Spender"','"nach oben blickend,"','"platziere den Rahmen darauf"','"und lege in diesen die Werkbank."']} } 1
give @a[distance=..15] minecraft:crafting_table{EigWeRezM.1Alle:true,display:{Lore:['"Platziere den Spender"','"nach oben blickend,"','"platziere den Rahmen darauf"','"und lege in diesen die Werkbank."']} } 1

# Für die drei Rezepte werden alle benötigten Gegenstände gegeben.
give @a[distance=..15] minecraft:golden_helmet{EigWeRezM.1Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 1
give @a[distance=..15] minecraft:gold_ingot{EigWeRezM.1Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 6
give @a[distance=..15] minecraft:emerald{EigWeRezM.1Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 3

give @a[distance=..15] minecraft:skeleton_skull{EigWeRezM.1Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 1
give @a[distance=..15] minecraft:bone{EigWeRezM.1Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 8
give @a[distance=..15] minecraft:bone_block{EigWeRezM.1Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 1

give @a[distance=..15] minecraft:diamond_sword{EigWeRezM.1Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 1
give @a[distance=..15] minecraft:potion{EigWeRezM.1Alle:true,display:{Lore:['"Rezept-Gegenstand"']},Potion:"minecraft:strength"} 1
give @a[distance=..15] minecraft:dragon_breath{EigWeRezM.1Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 3

# Damit Spieler die Rezepte nachschauen können, wird eine Truhe gesetzt, die diese anzeigt.
setblock ~ ~1 ~ minecraft:chest[facing=south]{Items:[{Slot:1b,id:"minecraft:golden_helmet",Count:1b},{Slot:3b,id:"minecraft:bone",Count:2b},{Slot:4b,id:"minecraft:skeleton_skull",Count:1b},{Slot:5b,id:"minecraft:bone",Count:2b},{Slot:7b,id:"minecraft:gold_ingot",Count:1b},{Slot:9b,id:"minecraft:gold_ingot",Count:1b},{Slot:10b,id:"minecraft:emerald",Count:3b},{Slot:11b,id:"minecraft:gold_ingot",Count:1b},{Slot:13b,id:"minecraft:bone_block",Count:1b},{Slot:15b,id:"minecraft:potion",Count:1b,tag:{Potion:"minecraft:strength"} },{Slot:16b,id:"minecraft:diamond_sword",Count:1b},{Slot:17b,id:"minecraft:dragon_breath",Count:3b},{Slot:19b,id:"minecraft:gold_ingot",Count:2b},{Slot:21b,id:"minecraft:bone",Count:2b},{Slot:23b,id:"minecraft:bone",Count:2b},{Slot:25b,id:"minecraft:gold_ingot",Count:1b}]} replace
