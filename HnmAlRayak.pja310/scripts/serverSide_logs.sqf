["ace_unconscious",{
    params["_unit","_state"];
    _unitName = name _unit;
    if(_state == true && isplayer _unit) then {
        timesUnconscious = timesUnconscious + 1;
        private _message = format ["%1 went unconscious. Total unconscious: %2", _unitName, timesUnconscious];
        _message remoteExec ["diag_log",2];
    }   
}]call CBA_fnc_addEventHandler;

addMissionEventHandler ["entityKilled", {
    params ["_unit", "_killer"];
    killer = _killer;
    if (side group _unit == civilian && {isPlayer _killer}) then {
        [] spawn {
            private _message = format ["Civilian was killed by %1", name killer];
            civieKilled = civieKilled + 1;
            private _message2 = format ["Total civilians killed: %1", civieKilled];
            _message remoteExec ["diag_log", 2];
            _message2 remoteExec ["diag_log",2];
        };
    }
}];

{ 
  [_x, "curatorObjectRemoteControlled", { 
    params ["_curator", "_player", "_unit", "_isRemoteControlled"];
    if _isRemoteControlled then { 
      _vehicleName = getText (configFile >> "CfgVehicles" >> typeOf vehicle _unit >> "displayName");
      private _message = format ["%1 is using %2 to remote control %3 (%4 [%5])", name _player, _curator, name vehicle _unit, _vehicleName, typeOf vehicle _unit]; 
      _message remoteExec ["diag_log", 2]; 
    } else {
      _vehicleName = getText (configFile >> "CfgVehicles" >> typeOf vehicle _unit >> "displayName");
      private _message = format ["%1 has stopped using %2 to remote control %3 (%4 [%5])", name _player, _curator, name vehicle _unit, _vehicleName, typeOf vehicle _unit]; 
      _message remoteExec ["diag_log", 2]; 
    }; 
  }] call BIS_fnc_addScriptedEventHandler; 
} forEach allCurators;
