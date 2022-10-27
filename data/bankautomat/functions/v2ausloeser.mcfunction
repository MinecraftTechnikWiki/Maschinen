# Der Wert des Piloten wird ausgelesen und in den Wert des Markierers gespeichert. Falls der Pilot nicht gefunden wurde, wird stattdessen der Wert null gespeichert.
execute store result score @s PZBankA.2Ausl run scoreboard players get @p[distance=..1] PZBankA.2Ausl

execute as @p[distance=..1,tag=!EtiBankA.2SpielerNummer] run function bankautomat:v2nummer

scoreboard players set @p[distance=..1,scores={PZBankA.2Ausl=5}] PZBankA.2Auswahl 1
scoreboard players set @p[distance=..1,scores={PZBankA.2Ausl=-5}] PZBankA.2Auswahl 0

#execute store result score VarBankA.2Laenge PZBankA.2Ausl run data get storage bankautomat:v2daten "EigBankA.2Konten"
#scoreboard players set VarBankA.2AktuellePosition PZBankA.2Ausl 0
scoreboard players set VarBankA.2Betrag PZBankA.2Wert 0
execute as @p[distance=..1] run function bankautomat:v2konten
scoreboard players operation @s PZBankA.2Wert = VarBankA.2Betrag PZBankA.2Wert

scoreboard players add @s[scores={PZBankA.2Ausl=1}] PZBankA.2Wert 1
scoreboard players remove @s[scores={PZBankA.2Ausl=-1,PZBankA.2Wert=2..}] PZBankA.2Wert 1

scoreboard players operation @s[scores={PZBankA.2Ausl=2}] PZBankA.2Wert *= KonstBankA.2ZWEI PZBankA.2Wert
scoreboard players operation @s[scores={PZBankA.2Ausl=-2,PZBankA.2Wert=2..}] PZBankA.2Wert /= KonstBankA.2ZWEI PZBankA.2Wert

scoreboard players set @s[scores={PZBankA.2Ausl=1..2,PZBankA.2Wert=2305..}] PZBankA.2Wert 2304

scoreboard players operation @s[scores={PZBankA.2Ausl=-3}] PZBankA.2Wert = @p[distance=..1] PZBankA.2Wert

execute if entity @s[scores={PZBankA.2Ausl=3..4}] store result score VarBankA.2Anzahl PZBankA.2Wert run clear @p[distance=..1] minecraft:emerald 0

scoreboard players operation @s[scores={PZBankA.2Ausl=3}] PZBankA.2Wert = VarBankA.2Anzahl PZBankA.2Wert

execute if score @s[scores={PZBankA.2Ausl=4}] PZBankA.2Wert > VarBankA.2Anzahl PZBankA.2Wert run scoreboard players set @s PZBankA.2Ausl 0

execute if entity @s[scores={PZBankA.2Ausl=0}] run tellraw @p[distance=..1,scores={PZBankA.2Ausl=4}] ["Bankautomat.2:\n",{"text":"Du hast nichts oder nicht genug um es einzuzahlen!","color":"red","bold":true} ]

execute if entity @s[scores={PZBankA.2Ausl=4}] run scoreboard players operation VarBankA.2Anzahl PZBankA.2Wert = @s PZBankA.2Wert
execute if entity @s[scores={PZBankA.2Ausl=4}] as @p[distance=..1] run function bankautomat:v2buchen

execute if entity @s[scores={PZBankA.2Ausl=4}] run scoreboard players operation @p[distance=..1] PZBankA.2Wert += @s PZBankA.2Wert

execute if score @s[scores={PZBankA.2Ausl=-4}] PZBankA.2Wert > @p[distance=..1] PZBankA.2Wert run scoreboard players set @s PZBankA.2Ausl 0

scoreboard players operation VarBankA.2Betrag PZBankA.2Wert = @s PZBankA.2Wert
execute as @p[distance=..1] run function bankautomat:v2konten

execute if entity @s[scores={PZBankA.2Ausl=0}] run tellraw @p[distance=..1,scores={PZBankA.2Ausl=-4}] ["Bankautomat.2:\n",{"text":"Du hast nichts auf deinem Konto um es auszahlen zu lassen!","color":"red","bold":true} ]

scoreboard players set @s[scores={PZBankA.2Ausl=-4,PZBankA.2Wert=128..}] PZBankA.2Ausl 0
execute if entity @s[scores={PZBankA.2Ausl=0,PZBankA.2Wert=128..}] run tellraw @p[distance=..1,scores={PZBankA.2Ausl=-4}] ["Bankautomat.2:\n",{"text":"Man kann maximal den Wert 127 vom Konto abbuchen!","color":"red","bold":true} ]

execute if entity @s[scores={PZBankA.2Ausl=-4}] run summon minecraft:item ~ ~ ~ {PickupDelay:32767s,Item:{id:"minecraft:emerald",Count:1b},Tags:["EtiBankA.2Alle","EtiBankA.2Ware"]}
execute if entity @s[scores={PZBankA.2Ausl=-4}] store result entity @e[type=minecraft:item,tag=EtiBankA.2Ware,sort=nearest,limit=1] Item.Count byte 1 run scoreboard players get @s PZBankA.2Wert
execute if entity @s[scores={PZBankA.2Ausl=-4}] run data modify entity @e[type=minecraft:item,tag=EtiBankA.2Ware,sort=nearest,limit=1] PickupDelay set value 0

execute if entity @s[scores={PZBankA.2Ausl=-4}] run scoreboard players operation @p[distance=..1,scores={PZBankA.2Ausl=-4}] PZBankA.2Wert -= @s PZBankA.2Wert

tellraw @p[distance=..1,scores={PZBankA.2Auswahl=0}] ["Bankautomat.2:\n",{"text":"buchung = ","bold":true},{"text":"buchung + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Buchung + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.2Ausl set 1"},"bold":true},"\n",{"text":"buchung = ","bold":true},{"text":"buchung - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Buchung - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.2Ausl set -1"},"bold":true},"\n",{"text":"buchung = ","bold":true},{"text":"buchung * 2","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Buchung * 2"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.2Ausl set 2"},"bold":true},"\n",{"text":"buchung = ","bold":true},{"text":"buchung / 2","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Buchung / 2"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.2Ausl set -2"},"bold":true},"\n",{"text":"buchung = ","bold":true},{"text":"kontostand","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für alles vom Konto"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.2Ausl set -3"},"bold":true},"\n",{"text":"buchung = ","bold":true},{"text":"Inventar()","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für alles im Inventar"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.2Ausl set 3"},"bold":true},"\n",{"text":"buchung == ","bold":true},{"score":{"name":"@s","objective":"PZBankA.2Wert"},"color":"dark_purple","bold":true},{"text":"€","color":"dark_purple","bold":true},"\n",{"text":"kontostand = ","bold":true},{"text":"haben(buchung)","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Betrag aus Inventar buchen"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.2Ausl set 4"},"bold":true},"\n",{"text":"kontostand = ","bold":true},{"text":"soll(buchung)","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Betrag vom Konto buchen"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.2Ausl set -4"},"bold":true},"\n",{"text":"kontostand == ","bold":true},{"score":{"name":"@p[distance=..1]","objective":"PZBankA.2Wert"},"color":"dark_purple","bold":true},{"text":"€","color":"dark_purple","bold":true}]

tellraw @p[distance=..1,scores={PZBankA.2Auswahl=1}] ["Bankautomat.2:\n",{"text":"buchung = ","bold":true},{"text":"buchung + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Buchung + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.2Ausl set 1"},"bold":true},"\n",{"text":"buchung = ","bold":true},{"text":"buchung - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Buchung - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.2Ausl set -1"},"bold":true}]

tellraw @p[distance=..1] ["",{"text":"seite = ","bold":true},{"text":"seite + 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Seite + 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.2Ausl set 5"},"bold":true},"\n",{"text":"seite = ","bold":true},{"text":"seite - 1","color":"gray","bold":true,"underlined":true,"hoverEvent":{"action":"show_text","contents":{"text":"Tippe für Seite - 1"} },"clickEvent":{"action":"run_command","value":"/trigger PZBankA.2Ausl set -5"},"bold":true}]

scoreboard players enable @p[distance=..1] PZBankA.2Ausl
scoreboard players set @p[distance=..1] PZBankA.2Ausl 0
