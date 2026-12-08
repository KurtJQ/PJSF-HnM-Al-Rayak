//Sets voice of player to have no custom voice on respawn
waitUntil {alive player};

[] spawn {
    _voice = speaker player;
    player setSpeaker "NoVoice";
    sleep 5;
    player setSpeaker _voice;
};