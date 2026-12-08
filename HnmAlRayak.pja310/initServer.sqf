
"arma3philippines" serverCommand "#monitords 20";

timesFriendlyFired = 0;
civieKilled = 0;
isEndex = false;
respawnTimer = 15;
timesUnconscious = 0;
publicVariable "timesFriendlyFired";
publicVariable "civieKilled";
publicVariable "isEndex";
publicVariable "respawnTimer";

//Do not remove the code block below

execVM "scripts\serverSide_logs.sqf";