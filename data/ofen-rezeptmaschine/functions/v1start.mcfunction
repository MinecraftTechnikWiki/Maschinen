# Ein Punkte-Ziel wird erstellt, um den Erhitzungsfortschritt speichern zu können.
scoreboard objectives add PZOfRezM.1Fort dummy ["Ofen-Rezeptmaschine.1: ",{"text":"Fortschritt des Erhitzungsvorgangs","bold":true}]

# Zwei Öfen und ein Rahmen wird dem Spieler gegeben. Damit kann er den präparierten Ofen konstruieren.
give @a[distance=..15] minecraft:furnace[minecraft:lore=['"Platziere den Ofen,"','"platziere den Rahmen darauf"','"und lege in diesen ebenfalls einen Ofen."'],minecraft:custom_data={EigOfRezM.1Alle:true}] 2
give @a[distance=..15] minecraft:item_frame[minecraft:lore=['"Platziere den Ofen,"','"platziere den Rahmen darauf"','"und lege in diesen ebenfalls einen Ofen."'],minecraft:custom_data={EigOfRezM.1Alle:true}] 1

# Um den präparierten Ofen zu aktivieren wird ein Lavaeimer und eine beliebige Anzahl Feuerkugeln benötigt.
give @a[distance=..15] minecraft:fire_charge[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigOfRezM.1Alle:true}] 64
give @a[distance=..15] minecraft:lava_bucket[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigOfRezM.1Alle:true}] 3

# Den Spielern werden Erhitzungsgegenstände gegeben, die im Ofen verwendet werden können.
give @a[distance=..15] minecraft:cobblestone[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigOfRezM.1Alle:true}] 64
give @a[distance=..15] minecraft:nether_gold_ore[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigOfRezM.1Alle:true}] 64
give @a[distance=..15] minecraft:acacia_log[minecraft:lore=['"Rezept-Gegenstand"'],minecraft:custom_data={EigOfRezM.1Alle:true}] 64

# Damit man das Rezept für den Ofen nachschauen kann, wird ein Ofen mit der richtigen Anordnung der Gegenstände platziert.
setblock ~ ~1 ~ minecraft:furnace[facing=south]{Items:[{Slot:0b,id:"minecraft:fire_charge",count:64},{Slot:1b,id:"minecraft:lava_bucket",count:1}]} replace
