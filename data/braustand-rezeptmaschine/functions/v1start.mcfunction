# Ein Punkte-Ziel für das Brauen wird erstellt.
scoreboard objectives add PZBrRezM.1Fort dummy ["Braustand-Rezeptmaschine.1: ",{"text":"Fortschritt des Brauvorgangs","bold":true}]

# Zwei Braustände und ein Rahmen wird den Spielern gegeben, mit dem sie den Aufbau starten können.
give @a[distance=..15] minecraft:brewing_stand[minecraft:lore=['"Platziere den Braustand,"','"platziere den Rahmen darauf"','"und lege in diesen ebenfalls den Braustand."'],minecraft:custom_data={EigBrRezM.1Alle:true}] 2
give @a[distance=..15] minecraft:item_frame[minecraft:lore=['"Platziere den Braustand,"','"platziere den Rahmen darauf"','"und lege in diesen ebenfalls den Braustand."'],minecraft:custom_data={EigBrRezM.1Alle:true}] 1

# Lohenstaub für das Betreiben des Braustandes wird gegeben.
give @a[distance=..15] minecraft:blaze_powder[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.1Alle:true}] 64

# Um die Tränke zu brauen, werden spezielle Zutaten den Spielern gegeben.
give @a[distance=..15] minecraft:fermented_spider_eye[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.1Alle:true}] 64
give @a[distance=..15] minecraft:gunpowder[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.1Alle:true}] 128
give @a[distance=..15] minecraft:dragon_breath[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.1Alle:true}] 64

# Um den Braustand in einen Schnellbrauer umzuwandeln werden Feuerresistenz-Tränke benötigt.
give @a[distance=..15] minecraft:splash_potion[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.1Alle:true},minecraft:potion_contents={potion:"minecraft:fire_resistance"}] 3

# Verschiedene Tränke, die man weiter brauen kann.
give @a[distance=..15] minecraft:potion[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.1Alle:true},minecraft:potion_contents={potion:"minecraft:night_vision"}] 2
give @a[distance=..15] minecraft:potion[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.1Alle:true},minecraft:potion_contents={potion:"minecraft:strength"}] 2
give @a[distance=..15] minecraft:potion[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.1Alle:true},minecraft:potion_contents={potion:"minecraft:luck"}] 2
give @a[distance=..15] minecraft:potion[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.1Alle:true},minecraft:potion_contents={potion:"minecraft:regeneration"}] 2
give @a[distance=..15] minecraft:potion[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigBrRezM.1Alle:true},minecraft:potion_contents={potion:"minecraft:swiftness"}] 2

# Um zu sehen, wie man den Braustand bestücken muss, damit er zum Schnellbrauer wird.
setblock ~ ~1 ~ minecraft:brewing_stand{Fuel:20b,Items:[{Slot:0b,id:"minecraft:splash_potion",count:1,components:{"minecraft:potion_contents":{potion:"minecraft:fire_resistance"} } },{Slot:1b,id:"minecraft:splash_potion",count:1,components:{"minecraft:potion_contents":{potion:"minecraft:fire_resistance"} } },{Slot:2b,id:"minecraft:splash_potion",count:1,components:{"minecraft:potion_contents":{potion:"minecraft:fire_resistance"} } },{Slot:3b,id:"minecraft:gunpowder",count:1},{Slot:4b,id:"minecraft:blaze_powder",count:63}]} replace
