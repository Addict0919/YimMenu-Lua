menu = gui.get_tab("Addict Speed")

-- Vehicle Speed --
function FastSpeed100(speed)
	local vehicle = PED.GET_VEHICLE_PED_IS_IN(PLAYER.PLAYER_PED_ID(), true)
    if vehicle then
        VEHICLE.MODIFY_VEHICLE_TOP_SPEED(vehicle, 100) 
    end
end

function FastSpeed9999999(speed)
	local vehicle = PED.GET_VEHICLE_PED_IS_IN(PLAYER.PLAYER_PED_ID(), true)
    if vehicle then
        VEHICLE.MODIFY_VEHICLE_TOP_SPEED(vehicle, 9999999) 
    end
end

function ResetSpeed(speed)
	local vehicle = PED.GET_VEHICLE_PED_IS_IN(PLAYER.PLAYER_PED_ID(), true)
    if vehicle then
        VEHICLE.MODIFY_VEHICLE_TOP_SPEED(vehicle, 1) 
    end
end

local Veh_Speed = menu:add_tab("Vehicle Speed ")

Veh_Speed:add_text("Set Speeds For Vehicle")

Veh_Speed:add_button("Boost 100", function()
	FastSpeed100()
end)

Veh_Speed:add_button("Addict boost 9999999", function()
	FastSpeed9999999()
end)

Veh_Speed:add_button("Reset Speed", function()
	ResetSpeed()
end)

------------------------------------------------------------------------------------------------------------------------------------------------------