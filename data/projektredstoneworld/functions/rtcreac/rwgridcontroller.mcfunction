# The central grid controller for the world, this will handle power distribution from both Dos and Blakewood reactors. The Blakewood(RTC) reactor already has some distribution determined by distributeturbine.mcfunction
scoreboard players set #rtcreactorloadctrl info 0
# Make sure RTC Reactor is processing if anything is offline
execute unless score #rtcpower info matches 1.. run scoreboard players set #rtcreactorloadctrl info 1
execute unless score #rtcpower info matches 1.. run forceload add 81 597
execute unless score #fipower info matches 1.. run scoreboard players set #rtcreactorloadctrl info 1
execute unless score #fipower info matches 1.. run forceload add 81 597
#execute unless score #blakewoodpower info matches 1.. run forceload add 81 597 Currently does not go to any relevant sectors
execute unless score #dosbackuppower info matches 1.. unless score #reactortemp info matches 300..1400 run scoreboard players set #rtcreactorloadctrl info 1
execute unless score #dosbackuppower info matches 1.. unless score #reactortemp info matches 300..1400 run forceload add 81 597

# Calculate FI Power if RTC is online from aux battery and we have dos reactor
execute if score #rtcpower info matches 1.. if score #fipower info matches 0 if score #reactortemp info matches 300..1400 run function projektredstoneworld:rtcreac/calcfipower
# Calculate RTC Power if we have dos reactor and RTC offline
execute if score #rtcpower info matches 0 if score #reactortemp info matches 300..1400 run function projektredstoneworld:rtcreac/calcrtcpower







execute if score #rtcpowerprev info matches 1.. unless score #rtcpower info matches 1.. run tellraw @a {"text":"[Grid Controller] Power Outage: Redstone Tower Complex. Please avoid elevators. Exit the towers by stairs until power is restored.","color":"#FF0000"}
execute if score #fipowerprev info matches 1.. unless score #fipower info matches 1.. run tellraw @a {"text":"[Grid Controller] Power Outage: Founding Island. Please avoid elevators. Exit the island by stairs until power is restored.","color":"#FF0000"}
#execute if score #blakewoodpowerprev info matches 1.. unless score #blakewoodpower info matches 1.. run tellraw @a {"text":"[Grid Controller] Power Outage: Blakewood","color":"#FF0000"}
execute if score #dosbackuppowerprev info matches 1.. unless score #dosbackuppower info matches 1.. unless score #reactortemp info matches 300..1400 run tellraw @a {"text":"[Grid Controller] Power Outage: Dos Region / Theme Park","color":"#FF0000"}
execute if score #dosbackuppowerprev info matches 0 unless score #dosbackuppower info matches 1.. if score #reactortempprev info matches 300..1400 unless score #reactortemp info matches 300..1400 run tellraw @a {"text":"[Grid Controller] Power Outage: Dos Region / Theme Park","color":"#FF0000"}

execute if score #rtcpowerprev info matches 0 if score #rtcpower info matches 1.. run tellraw @a {"text":"[Grid Controller] Power Restored: Redstone Tower Complex","color":"#00FF00"}
execute if score #fipowerprev info matches 0 if score #fipower info matches 1.. run tellraw @a {"text":"[Grid Controller] Power Restored: Founding Island","color":"#00FF00"}
#execute if score #blakewoodpowerprev info matches 0 unless score #blakewoodpower info matches 1.. run tellraw @a {"text":"[Grid Controller] Power Restored: Blakewood","color":"#00FF00"}
execute if score #dosbackuppowerprev info matches 0 if score #dosbackuppower info matches 1.. unless score #reactortempprev info matches 300..1400 run tellraw @a {"text":"[Grid Controller] Power Restored: Dos Region / Theme Park","color":"#00FF00"}
execute if score #dosbackuppowerprev info matches 0 unless score #dosbackuppower info matches 1.. unless score #reactortempprev info matches 300..1400 if score #reactortemp info matches 300..1400 run tellraw @a {"text":"[Grid Controller] Power Restored: Dos Region / Theme Park","color":"#00FF00"}

scoreboard players operation #rtcpowerprev info = #rtcpower info
scoreboard players operation #fipowerprev info = #fipower info
#scoreboard players operation #blakewoodpowerprev info = #blakewoodpower info
scoreboard players operation #dosbackuppowerprev info = #dosbackuppower info
scoreboard players operation #reactortempprev info = #reactortemp info