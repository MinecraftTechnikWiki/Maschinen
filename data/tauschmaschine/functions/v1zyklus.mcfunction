# Wenn der Rüstungsständer gerade erst gesetzt wurde, wird die Erstellen-Funktion geladen.
execute as @e[type=minecraft:armor_stand,tag=EtiTausM.1Erstellen] at @s run function tauschmaschine:v1erstellen

# Hat der Spieler auf das Schild geklickt, wird die Handels-Funktion geladen.
execute as @a[scores={PZTausM.1Ausl=2}] at @s at @e[distance=..3,type=minecraft:armor_stand,tag=EtiTausM.1Automat,sort=nearest,limit=1] run function tauschmaschine:v1handel

# Wenn der Spieler Ware in die Tauschmaschine einbringen will, wird die Waren-Funktion geladen.
execute at @a[scores={PZTausM.1Ausl=-1}] as @e[distance=..3,type=minecraft:armor_stand,tag=EtiTausM.1Ware,sort=nearest,limit=1] at @s run function tauschmaschine:v1ware

# Wenn kein Schild mehr am Automaten ist, wird dieser entfernt.
execute as @e[type=minecraft:armor_stand,tag=EtiTausM.1Schild] at @s unless block ~ ~ ~ minecraft:oak_sign run kill @s

# Damit die spieler immer den Auslöser aktiveren können, wird dieser bei ihnen auf null gesetzt und sie erhalten die Berechtigung.
execute at @e[type=minecraft:armor_stand,tag=EtiTausM.1Schild] run scoreboard players set @a[distance=..5] PZTausM.1Ausl 0
execute at @e[type=minecraft:armor_stand,tag=EtiTausM.1Schild] run scoreboard players enable @a[distance=..5] PZTausM.1Ausl
