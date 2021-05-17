# Es werden drei Punkte-Ziel erstellt.
scoreboard objectives add PZBrRezM.2Fort dummy ["Braustand-Rezeptmaschine.2: ",{"text":"Fortschritt der Erhitzung","bold":true}]
scoreboard objectives add PZBrRezM.2Dau dummy ["Braustand-Rezeptmaschine.2: ",{"text":"Dauer der Erhitzung","bold":true}]
scoreboard objectives add PZBrRezM.2Zut dummy ["Braustand-Rezeptmaschine.2: ",{"text":"Zutaten für Tränke","bold":true}]

# Es wird eine Konstante mit dem wert 20 erstellt.
scoreboard players set KonstBrRezM.2ZWANZIG PZBrRezM.2Fort 20

# Es wird ein NBT-Speicher für das Speichern von Tränken angelegt.
data merge storage braustand-rezeptmaschine:v2daten {EigBrRezM.2Trank:{} }

# Es wird ein Spender, ein Rahmen und ein Braustand an die Spieler gegeben, um den simulierten Braustand aufbauen zu können.
give @a[distance=..15] minecraft:dropper{EigBrRezM.2Alle:true,display:{Lore:['"Platziere den Spender,"','"platziere den Rahmen darauf"','"und lege in diesen den Braustand."']} } 1
give @a[distance=..15] minecraft:item_frame{EigBrRezM.2Alle:true,display:{Lore:['"Platziere den Spender,"','"platziere den Rahmen darauf"','"und lege in diesen den Braustand."']} } 1
give @a[distance=..15] minecraft:brewing_stand{EigBrRezM.2Alle:true,display:{Lore:['"Platziere den Spender,"','"platziere den Rahmen darauf"','"und lege in diesen den Braustand."']} } 1

# Lohenpulver für das Brauen wird gegeben.
give @a[distance=..15] minecraft:blaze_powder{EigBrRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 64

# Es werden an die Spieler drei Zutaten gegeben, die man zum brauen nutzen kann.
give @a[distance=..15] minecraft:fermented_spider_eye{EigBrRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 64
give @a[distance=..15] minecraft:gunpowder{EigBrRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 64
give @a[distance=..15] minecraft:dragon_breath{EigBrRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']} } 64

# Es werden verschiedene Tränke gegeben, die man weiter verbrauen kann.
give @a[distance=..15] minecraft:potion{EigBrRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']},Potion:"minecraft:night_vision"} 2
give @a[distance=..15] minecraft:potion{EigBrRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']},Potion:"minecraft:strength"} 2
give @a[distance=..15] minecraft:potion{EigBrRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']},Potion:"minecraft:luck"} 2
give @a[distance=..15] minecraft:potion{EigBrRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']},Potion:"minecraft:regeneration"} 2
give @a[distance=..15] minecraft:potion{EigBrRezM.2Alle:true,display:{Lore:['"Rezept-Gegenstand"']},Potion:"minecraft:swiftness"} 2
