
[compileScript ["core\init.sqf"]] call CBA_fnc_directCall;

[] execVM "AIskill.sqf";	//REMOVE IF VCOM IS ENABLED

//Advanced Towing and Slingloading
[] spawn a3ph_fnc_advancedSlingLoad;
[] spawn a3ph_fnc_advancedTowing;

if (isServer) then {
    [] call compileFinal preprocessFileLineNumbers "scripts\show_fps.sqf";
};

if (!isDedicated && !hasInterface && isMultiplayer) then {
    execVM "scripts\show_fps.sqf";
};

player addrating 100000; // for disabling Pardon feature

