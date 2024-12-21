# Wenn der Spieler in das Menü geklickt hat, werden die Gegenstände aus seinem Inventar entfernt. Ebenso werden Gegenstände gelöscht, falls er sie gedroppt hat.
execute as @a[distance=..5] store success score @s PZTausM.2Wert run clear @s *[minecraft:custom_data~{EigTausM.2Menu:true}]
execute as @a[distance=..5,scores={PZTausM.2Wert=0}] store success score @s PZTausM.2Wert run kill @e[distance=..5,type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{EigTausM.2Alle:true} } } }]

# Nur, wenn die Lore gerade erzeugt wurde, hat sie keine Gegenstände in sich und nur dann erhält der Spieler eine Nachricht in der erklärt wird, wie er die Güterlore benutzen kann.
execute if entity @s[scores={PZTausM.2Wert=0}] run tellraw @p[distance=..5] ["Tauschmaschine.2:\n",{"text":"Tätige einen Rechtsklick auf die Güterlore und lege zwei verschiedene Gegenstände in die zwei leeren Felder und tippe dann den Trichter an um Handelsangebote hinzuzufügen.","bold":true}]

# Wenn der Spieler auf den Trichter geklickt hat, wird die Hinzufügen-Funktion geladen.
execute if entity @p[distance=..5,scores={PZTausM.2Wert=1}] if entity @s[nbt=!{Items:[{Slot:4b,id:"minecraft:hopper",count:1}]}] run function tauschmaschine:v2hinzufuegen

# Wenn der Spieler auf die Güterlore geklickt hat, wird die Nächstes-Funktion geladen.
execute if entity @p[distance=..5,scores={PZTausM.2Wert=1}] if entity @s[nbt=!{Items:[{Slot:13b,id:"minecraft:chest_minecart",count:1}]}] run function tauschmaschine:v2naechstes

# Wenn der Spieler auf die Truhe geklickt hat, wird die Handels-Funktion geladen.
execute if entity @p[distance=..5,scores={PZTausM.2Wert=1}] if entity @s[nbt=!{Items:[{Slot:22b,id:"minecraft:chest",count:1}]}] run function tauschmaschine:v2handel

# Alle Slots die nicht gebraucht werden, werden mit schwarzen Glasscheiben belegt. Die Menü-Schaltflächen werden mit entsprechenden Gegenstände ausgestattet.
item replace entity @s container.0 with minecraft:black_stained_glass_pane
item replace entity @s container.1 with minecraft:black_stained_glass_pane
item replace entity @s container.2 with minecraft:black_stained_glass_pane
item replace entity @s container.3 with minecraft:black_stained_glass_pane

item replace entity @s container.4 with minecraft:hopper[minecraft:custom_name='{"text":"Tauschangebot hinzufügen","color":"red","bold":true}',minecraft:custom_data={EigTausM.2Alle:true,EigTausM.2Menu:true}]

item replace entity @s container.5 with minecraft:black_stained_glass_pane
item replace entity @s container.6 with minecraft:black_stained_glass_pane
item replace entity @s container.7 with minecraft:black_stained_glass_pane
item replace entity @s container.8 with minecraft:black_stained_glass_pane
item replace entity @s container.9 with minecraft:black_stained_glass_pane
item replace entity @s container.10 with minecraft:black_stained_glass_pane
item replace entity @s container.12 with minecraft:black_stained_glass_pane

item replace entity @s container.13 with minecraft:chest_minecart[minecraft:custom_name='{"text":"Nächstes Tauschangebot","color":"yellow","bold":true}',minecraft:custom_data={EigTausM.2Alle:true,EigTausM.2Menu:true}]

item replace entity @s container.14 with minecraft:black_stained_glass_pane
item replace entity @s container.16 with minecraft:black_stained_glass_pane
item replace entity @s container.17 with minecraft:black_stained_glass_pane
item replace entity @s container.18 with minecraft:black_stained_glass_pane
item replace entity @s container.19 with minecraft:black_stained_glass_pane
item replace entity @s container.20 with minecraft:black_stained_glass_pane
item replace entity @s container.21 with minecraft:black_stained_glass_pane

item replace entity @s container.22 with minecraft:chest[minecraft:custom_name='{"text":"Angebot annehmen","color":"green","bold":true}',minecraft:custom_data={EigTausM.2Alle:true,EigTausM.2Menu:true}]

item replace entity @s container.23 with minecraft:black_stained_glass_pane
item replace entity @s container.24 with minecraft:black_stained_glass_pane
item replace entity @s container.25 with minecraft:black_stained_glass_pane
item replace entity @s container.26 with minecraft:black_stained_glass_pane

data modify entity @s Items[{id:"minecraft:black_stained_glass_pane"}].components merge value {"minecraft:custom_data":{EigTausM.2Alle:true,EigTausM.2Menu:true},"minecraft:custom_name":'{"text":""}' }
