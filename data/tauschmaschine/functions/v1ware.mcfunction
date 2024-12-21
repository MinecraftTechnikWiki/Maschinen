# Zuerst wird geprüft ob der Spieler überhaupt einen Gegenstand in der Hand hält. Wenn das der Fall ist, erhält er selbst ein Etikett und der Automat den Wert eins.
execute store success score @s PZTausM.1Ausl run tag @p[distance=..5,scores={PZTausM.1Ausl=-1},nbt={SelectedItem:{} }] add EtiTausM.1WareInHand

# Damit de Preis im Schild angezeigt werden kann, wird die Stapel-Größe in eine Variable gespeichert.
execute store result score VarTausM.1Preis PZTausM.1Ausl run data get entity @p[distance=..5,tag=EtiTausM.1WareInHand] SelectedItem.count

# Wenn der Spieler einen Gegenstand in der Hand hält, wird der Text des Schildes so angepasst, dass der Preis sichtbar wird.
execute if entity @s[scores={PZTausM.1Ausl=1}] run data modify block ~ ~ ~ front_text.messages[3] set value '["",{"score":{"name":"VarTausM.1Preis","objective":"PZTausM.1Ausl"},"color":"white","bold":true},{"text":"x","color":"white","bold":true}]'

# Der Automat bekommt in die erste Hand den zu handelnden Gegenstand kopiert.
item replace entity @s[tag=!EtiTausM.1ErsteWare,scores={PZTausM.1Ausl=1}] weapon.offhand from entity @p[distance=..5,tag=EtiTausM.1WareInHand] weapon.mainhand

# Wenn der Automat seinen zweiten Gegenstand erhalten hat, bekommt der Spieler eine Nachricht, das Schild einen weiteren Auslöse-Wert und der Automat bekommt seine Etiketten geändert.
execute if entity @s[tag=EtiTausM.1Ware,tag=!EtiTausM.1ErsteWare,scores={PZTausM.1Ausl=1}] run tellraw @a[distance=..5] ["Tauschmaschine.1:\n",{"text":"Nimm eine Ware mit der geforderten Stapel-Anzahl in die Hand und rechtsklicke auf das Schild um den Handel zu beginnen.","bold":true}]
execute if entity @s[tag=EtiTausM.1Ware,tag=!EtiTausM.1ErsteWare,scores={PZTausM.1Ausl=1}] run data modify block ~ ~ ~ front_text.messages[2] set value '{"text":"","clickEvent":{"action":"run_command","value":"/trigger PZTausM.1Ausl set 2"} }'
tag @s[tag=EtiTausM.1Ware,tag=!EtiTausM.1ErsteWare,scores={PZTausM.1Ausl=1}] add EtiTausM.1Automat
tag @s[tag=EtiTausM.1Ware,tag=!EtiTausM.1ErsteWare,scores={PZTausM.1Ausl=1}] remove EtiTausM.1Ware

# Bei der ersten Ware, wird der Gegenstand vom Spieler in die erste Hand des Automaten gelegt.
item replace entity @s[tag=EtiTausM.1ErsteWare,scores={PZTausM.1Ausl=1}] weapon.mainhand from entity @p[distance=..5,tag=EtiTausM.1WareInHand] weapon.mainhand
execute if entity @s[tag=EtiTausM.1ErsteWare,scores={PZTausM.1Ausl=1}] run data modify block ~ ~ ~ front_text.messages[1] set from block ~ ~ ~ front_text.messages[3]
tag @s[tag=EtiTausM.1ErsteWare,scores={PZTausM.1Ausl=1}] remove EtiTausM.1ErsteWare

# Der Spieler bekommt das Etikett entfernt und erhält den Wert eins dafür.
execute as @p[distance=..5,tag=EtiTausM.1WareInHand] store success score @s PZTausM.1Ausl run tag @s remove EtiTausM.1WareInHand
