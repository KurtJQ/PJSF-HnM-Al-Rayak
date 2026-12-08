
//Fuel Consumption script
player addEventHandler ["GetInMan", {[_this select 2] execVM "scripts\functions\logi\kp_fuel_consumption.sqf";}];

addMissionEventHandler ["entityKilled", {_this call a3ph_fnc_civKilled}];

["qte_ace_medical_enable", false, 0, "client", true] call cba_settings_fnc_set;

//Do not remove the EventHandler code block down below.

execVM "scripts\clientSide_logs.sqf";