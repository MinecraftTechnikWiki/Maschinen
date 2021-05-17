# Es werden drei Punkte-Ziele erstellt.
scoreboard objectives add PZOfRezM.2Fort dummy ["Ofen-Rezeptmaschine.2: ",{"text":"Fortschritt der Erhitzung","bold":true}]
scoreboard objectives add PZOfRezM.2Dau dummy ["Ofen-Rezeptmaschine.2: ",{"text":"Dauer der Erhitzung","bold":true}]
scoreboard objectives add PZOfRezM.2Mat dummy ["Ofen-Rezeptmaschine.2: ",{"text":"Material","bold":true}]

# Es wird eine Konstante mit dem festen Wert 20 erstellt.
scoreboard players set KonstOfRezM.2ZWANZIG PZOfRezM.2Fort 20

# Ein Spender, ein Rahmen und ein Ofen werden für den simulierten Ofen benötigt, weswegen sie an die Spieler ausgegeben werden.
give @a[distance=..15] minecraft:dropper{EigOfRezM.2Alle:true,display:{Lore:['"Platziere den Spender,"','"platziere den Rahmen darauf"','"und lege in diesen den Ofen."']} } 1
give @a[distance=..15] minecraft:item_frame{EigOfRezM.2Alle:true,display:{Lore:['"Platziere den Spender,"','"platziere den Rahmen darauf"','"und lege in diesen den Ofen."']} } 1
give @a[distance=..15] minecraft:furnace{EigOfRezM.2Alle:true,display:{Lore:['"Platziere den Spender,"','"platziere den Rahmen darauf"','"und lege in diesen den Ofen."']} } 1

# An die Spieler wird Brennmaterial verteilt.
give @a[distance=..15] minecraft:coal{EigOfRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 64
give @a[distance=..15] minecraft:coal_block{EigOfRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 64
give @a[distance=..15] minecraft:lava_bucket{EigOfRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 3

# An die Spieler wird Material ausgeliefert, dass erhitzt werden kann.
give @a[distance=..15] minecraft:iron_door{EigOfRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 64
give @a[distance=..15] minecraft:basalt{EigOfRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 64
give @a[distance=..15] minecraft:diamond_block{EigOfRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 64
