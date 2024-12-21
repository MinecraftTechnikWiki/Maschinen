# Es werden drei Punkte-Ziele erstellt.
scoreboard objectives add PZOfRezM.2Fort dummy ["Ofen-Rezeptmaschine.2: ",{"text":"Fortschritt der Erhitzung","bold":true}]
scoreboard objectives add PZOfRezM.2Dau dummy ["Ofen-Rezeptmaschine.2: ",{"text":"Dauer der Erhitzung","bold":true}]
scoreboard objectives add PZOfRezM.2Mat dummy ["Ofen-Rezeptmaschine.2: ",{"text":"Material","bold":true}]

# Es wird eine Konstante mit dem festen Wert 20 erstellt.
scoreboard players set KonstOfRezM.2ZWANZIG PZOfRezM.2Fort 20

# Ein Spender, ein Rahmen und ein Ofen werden für den simulierten Ofen benötigt, weswegen sie an die Spieler ausgegeben werden.
give @a[distance=..15] minecraft:dropper[minecraft:lore=['"Platziere den Spender,"','"platziere den Rahmen darauf"','"und lege in diesen den Ofen."'],minecraft:custom_data={EigOfRezM.2Alle:true}] 1
give @a[distance=..15] minecraft:item_frame[minecraft:lore=['"Platziere den Spender,"','"platziere den Rahmen darauf"','"und lege in diesen den Ofen."'],minecraft:custom_data={EigOfRezM.2Alle:true}] 1
give @a[distance=..15] minecraft:furnace[minecraft:lore=['"Platziere den Spender,"','"platziere den Rahmen darauf"','"und lege in diesen den Ofen."'],minecraft:custom_data={EigOfRezM.2Alle:true}] 1

# An die Spieler wird Brennmaterial verteilt.
give @a[distance=..15] minecraft:coal[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigOfRezM.2Alle:true}] 64
give @a[distance=..15] minecraft:coal_block[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigOfRezM.2Alle:true}] 64
give @a[distance=..15] minecraft:lava_bucket[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigOfRezM.2Alle:true}] 3

# An die Spieler wird Material ausgeliefert, dass erhitzt werden kann.
give @a[distance=..15] minecraft:iron_door[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigOfRezM.2Alle:true}] 64
give @a[distance=..15] minecraft:basalt[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigOfRezM.2Alle:true}] 64
give @a[distance=..15] minecraft:diamond_block[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigOfRezM.2Alle:true}] 64
