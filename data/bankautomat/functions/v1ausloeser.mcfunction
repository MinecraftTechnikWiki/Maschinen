# Der Wert des Spielers wird ausgelesen und in den Wert des Rüstungsständers gespeichert. Falls der Spieler nicht gefunden wurde, wird stattdessen der Wert null gespeichert. Zusätzlich bekommt der Spieler den Wert null aufsummiert, sodass er in jedem Fall einen Wert besitzt, falls er noch keinen hat.
execute store result score @s PZBankA.1Ausl run scoreboard players get @p[distance=..1] PZBankA.1Ausl
scoreboard players add @p[distance=..1] PZBankA.1Wert 0

# Der Wert der Buchtung wird um eins erhöht oder verringert.
scoreboard players add @s[scores={PZBankA.1Ausl=1}] PZBankA.1Wert 1
scoreboard players remove @s[scores={PZBankA.1Ausl=-1,PZBankA.1Wert=2..}] PZBankA.1Wert 1

# Der Wert der Buchung wird mal oder geteilt durch zwei genommen.
scoreboard players operation @s[scores={PZBankA.1Ausl=2}] PZBankA.1Wert *= KonstBankA.1ZWEI PZBankA.1Wert
scoreboard players operation @s[scores={PZBankA.1Ausl=-2,PZBankA.1Wert=2..}] PZBankA.1Wert /= KonstBankA.1ZWEI PZBankA.1Wert

# Falls der Wert der Buchung den maximalen Wert überschreitet wird er entsprechend auf das Maximum gesetzt.
scoreboard players set @s[scores={PZBankA.1Ausl=1..2,PZBankA.1Wert=2305..}] PZBankA.1Wert 2304

# Der Betrag des Spielers wird auf den Rüstungsständer übertragen.
scoreboard players operation @s[scores={PZBankA.1Ausl=-3}] PZBankA.1Wert = @p[distance=..1] PZBankA.1Wert

# Die Anzahl der Smaragde des Spielers wird ausgelesen.
execute if entity @s[scores={PZBankA.1Ausl=3..4}] store result score VarBankA.1Anzahl PZBankA.1Wert run clear @p[distance=..1] minecraft:emerald 0

# Der Wert wird auf die Anzahl festgelegt.
scoreboard players operation @s[scores={PZBankA.1Ausl=3}] PZBankA.1Wert = VarBankA.1Anzahl PZBankA.1Wert

# Reicht der Wert nicht aus, weil der Spieler nicht genug Smaragde bei sich hat, wird der Auslöse-Wert auf null gesetzt.
execute if score @s[scores={PZBankA.1Ausl=4}] PZBankA.1Wert > VarBankA.1Anzahl PZBankA.1Wert run scoreboard players set @s PZBankA.1Ausl 0

# Reicht der Wert nicht aus, bekommt der Spieler eine Fehlermeldung.
execute if entity @s[scores={PZBankA.1Ausl=0}] run tellraw @p[distance=..1,scores={PZBankA.1Ausl=4}] ["Bankautomat.1:\n",{"text":"Du hast nichts oder nicht genug um es einzuzahlen!","color":"red","bold":true} ]

# Wenn das Inventar genug Smaragde beinhaltet, wird die Variable auf die Anzahl der Smaragde gesetzt und anschließend wird die Buchen-Funktion vom Spieler aus aufgerufen.
execute if entity @s[scores={PZBankA.1Ausl=4}] run scoreboard players operation VarBankA.1Anzahl PZBankA.1Wert = @s PZBankA.1Wert
execute if entity @s[scores={PZBankA.1Ausl=4}] as @p[distance=..1,] run function bankautomat:v1buchen

# Der Betrag wird dem Spieler gutgeschrieben.
execute if entity @s[scores={PZBankA.1Ausl=4}] run scoreboard players operation @p[distance=..1] PZBankA.1Wert += @s PZBankA.1Wert

# Wenn der Spieler seinen Betrag auf der Bank abbuchen will, muss er mindestens genauso viel auf dem Konto haben, ansonsten wird der Wert auf null gesetzt.
execute if score @s[scores={PZBankA.1Ausl=-4}] PZBankA.1Wert > @p[distance=..1] PZBankA.1Wert run scoreboard players set @s PZBankA.1Ausl 0

# Hat der Spieler nicht genug, wird ihm eine Fehlermeldung ausgegeben.
execute if entity @s[scores={PZBankA.1Ausl=0}] run tellraw @p[distance=..1,scores={PZBankA.1Ausl=-4}] ["Bankautomat.1:\n",{"text":"Du hast nichts auf deinem Konto um es auszahlen zu lassen!","color":"red","bold":true} ]

# Falls der Spieler einen Betrag größer als 127 abbuchen will, wird ihm ebenfalls eine Fehlermeldung gegeben.
scoreboard players set @s[scores={PZBankA.1Ausl=-4,PZBankA.1Wert=128..}] PZBankA.1Ausl 0
execute if entity @s[scores={PZBankA.1Ausl=0,PZBankA.1Wert=128..}] run tellraw @p[distance=..1,scores={PZBankA.1Ausl=-4}] ["Bankautomat.1:\n",{"text":"Man kann maximal den Wert 127 vom Konto abbuchen!","color":"red","bold":true} ]

# Der Drop wird erzeugt, sodass der Spieler ihn direkt aufnehmen kann.
execute if entity @s[scores={PZBankA.1Ausl=-4}] run summon minecraft:item ~ ~ ~ {PickupDelay:32767s,Item:{id:"minecraft:emerald",Count:1b},Tags:["EtiBankA.1Alle","EtiBankA.1Ware"]}
execute if entity @s[scores={PZBankA.1Ausl=-4}] store result entity @e[type=minecraft:item,tag=EtiBankA.1Ware,sort=nearest,limit=1] Item.Count byte 1 run scoreboard players get @s PZBankA.1Wert
execute if entity @s[scores={PZBankA.1Ausl=-4}] run data modify entity @e[type=minecraft:item,tag=EtiBankA.1Ware,sort=nearest,limit=1] PickupDelay set value 0

# Der abgebuchte Betrag wird vom Konto abgezogen.
execute if entity @s[scores={PZBankA.1Ausl=-4}] run scoreboard players operation @p[distance=..1,scores={PZBankA.1Ausl=-4}] PZBankA.1Wert -= @s PZBankA.1Wert

# Dem Spieler wird die Nachricht im Chat angezeigt, in dem sich mehrere Schaltflächen befinden auf die er klicken kann.
tellraw @p[distance=..1] ["Bankautomat.1:\n",{"text":"buchung = ","bold":true},{"text":"buchung + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Buchung + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.1Ausl set 1"},"bold":true},"\n",{"text":"buchung = ","bold":true},{"text":"buchung - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Buchung - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.1Ausl set -1"},"bold":true},"\n",{"text":"buchung = ","bold":true},{"text":"buchung * 2","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Buchung * 2"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.1Ausl set 2"},"bold":true},"\n",{"text":"buchung = ","bold":true},{"text":"buchung / 2","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Buchung / 2"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.1Ausl set -2"},"bold":true},"\n",{"text":"buchung = ","bold":true},{"text":"kontostand","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für alles vom Konto"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.1Ausl set -3"},"bold":true},"\n",{"text":"buchung = ","bold":true},{"text":"Inventar()","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für alles im Inventar"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.1Ausl set 3"},"bold":true},"\n",{"text":"buchung == ","bold":true},{"score":{"name":"@s","objective":"PZBankA.1Wert"},"color":"dark_purple","bold":true},{"text":"€","color":"dark_purple","bold":true},"\n",{"text":"kontostand = ","bold":true},{"text":"haben(buchung)","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Betrag aus Inventar buchen"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.1Ausl set 4"},"bold":true},"\n",{"text":"kontostand = ","bold":true},{"text":"soll(buchung)","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Betrag vom Konto buchen"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.1Ausl set -4"},"bold":true},"\n",{"text":"kontostand == ","bold":true},{"score":{"name":"@p[distance=..1]","objective":"PZBankA.1Wert"},"color":"dark_purple","bold":true},{"text":"€","color":"dark_purple","bold":true}]

# Der Wert wird wieder auf null gesetzt und der Spieler bekommt die Berechtigung erneut auf die Schaltflächen klicken zu können.
scoreboard players enable @p[distance=..1] PZBankA.1Ausl
scoreboard players set @p[distance=..1] PZBankA.1Ausl 0
