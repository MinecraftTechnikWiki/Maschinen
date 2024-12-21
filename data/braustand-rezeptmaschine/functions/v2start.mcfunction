# Es werden drei Punkte-Ziel erstellt.
scoreboard objectives add PZBrRezM.2Fort dummy ["Braustand-Rezeptmaschine.2: ",{"text":"Fortschritt der Erhitzung","bold":true}]
scoreboard objectives add PZBrRezM.2Dau dummy ["Braustand-Rezeptmaschine.2: ",{"text":"Dauer der Erhitzung","bold":true}]
scoreboard objectives add PZBrRezM.2Zut dummy ["Braustand-Rezeptmaschine.2: ",{"text":"Zutaten für Tränke","bold":true}]

# Es wird eine Konstante mit dem wert 20 erstellt.
scoreboard players set KonstBrRezM.2ZWANZIG PZBrRezM.2Fort 20

# Es wird ein Datenspeicher für das Speichern von Tränken angelegt.
data merge storage braustand-rezeptmaschine:v2daten {EigBrRezM.2Trank:{} }

# Es wird ein Spender, ein Rahmen und ein Braustand an die Spieler gegeben, um den simulierten Braustand aufbauen zu können.
give @a[distance=..15] minecraft:dropper[minecraft:lore=['"Platziere den Spender,"','"platziere den Rahmen darauf"','"und lege in diesen den Braustand."'],minecraft:custom_data={EigBrRezM.2Alle:true}] 1
give @a[distance=..15] minecraft:item_frame[minecraft:lore=['"Platziere den Spender,"','"platziere den Rahmen darauf"','"und lege in diesen den Braustand."'],minecraft:custom_data={EigBrRezM.2Alle:true}] 1
give @a[distance=..15] minecraft:brewing_stand[minecraft:lore=['"Platziere den Spender,"','"platziere den Rahmen darauf"','"und lege in diesen den Braustand."'],minecraft:custom_data={EigBrRezM.2Alle:true}] 1

# Lohenpulver für das Brauen wird gegeben.
give @a[distance=..15] minecraft:blaze_powder[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.2Alle:true}] 64

# Es werden an die Spieler drei Zutaten gegeben, die man zum brauen nutzen kann.
give @a[distance=..15] minecraft:fermented_spider_eye[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.2Alle:true}] 64
give @a[distance=..15] minecraft:gunpowder[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.2Alle:true}] 64
give @a[distance=..15] minecraft:dragon_breath[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.2Alle:true}] 64

# Es werden verschiedene Tränke gegeben, die man weiter verbrauen kann.
give @a[distance=..15] minecraft:potion[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.2Alle:true},minecraft:potion_contents={potion:"minecraft:night_vision"}] 2
give @a[distance=..15] minecraft:potion[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.2Alle:true},minecraft:potion_contents={potion:"minecraft:strength"}] 2
give @a[distance=..15] minecraft:potion[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.2Alle:true},minecraft:potion_contents={potion:"minecraft:luck"}] 2
give @a[distance=..15] minecraft:potion[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.2Alle:true},minecraft:potion_contents={potion:"minecraft:regeneration"}] 2
give @a[distance=..15] minecraft:potion[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.2Alle:true},minecraft:potion_contents={potion:"minecraft:swiftness"}] 2
