$execute run data modify storage manhunt:seedlist currentSeed set from storage manhunt:seedlist seeds[$(seedType)][$(selector)]

execute run function manhunt:worldgenerator/generatemanhunt with storage manhunt:seedlist