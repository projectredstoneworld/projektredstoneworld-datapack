# Calculate FI - Full
scoreboard players set #fipower info 40
execute if score #time info matches 23000.. run scoreboard players add #fipower info 20
execute if score #time info matches 0..5000 run scoreboard players add #fipower info 20
execute if score #time info matches 5001..11999 run scoreboard players add #fipower info 30
execute if score #time info matches 12000..17999 run scoreboard players add #fipower info 5
scoreboard players operation #rtcreactorintermediate info = #fiplayercount info
scoreboard players operation #rtcreactorintermediate info *= 4 CONSTANTS
scoreboard players operation #fipower info += #rtcreactorintermediate info
execute if score #fipower info matches 101.. run scoreboard players set #fipower info 100