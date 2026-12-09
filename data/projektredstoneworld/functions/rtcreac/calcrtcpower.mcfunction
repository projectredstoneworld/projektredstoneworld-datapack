scoreboard players set #rtcpower info 60
execute if score #time info matches 23000.. run scoreboard players add #rtcpower info 25
execute if score #time info matches 0..5000 run scoreboard players add #rtcpower info 25
execute if score #time info matches 5001..11999 run scoreboard players add #rtcpower info 35
execute if score #time info matches 12000..17999 run scoreboard players add #rtcpower info 10
scoreboard players operation #rtcreactorintermediate info = #rtcplayercount info
scoreboard players operation #rtcreactorintermediate info *= 7 CONSTANTS
scoreboard players operation #rtcpower info += #rtcreactorintermediate info
execute if score #rtcpower info matches 161.. run scoreboard players set #rtcpower info 160