ini_open("options.dat");
date_set_timezone(timezone_utc);
audio_disabled = ini_read_string("Options","audioon", "ON");
showtutorial = ini_read_string("Options","showtutorial", "NO");

p1control = ini_read_string("Options", "p1control", ".");
p2control = ini_read_string("Options", "p2control", ".");

totalkills = ini_read_real("Options", "totalkills", 0);
totalhits = ini_read_real("Options", "totalhits", 0);
timeplayed = ini_read_real("Options", "timeplayed", 0);

Ttimestoped = ini_read_real("Options", "Ttimestoped", 0);

BOSSCHALLENGEMODE = ini_read_real("Options", "BossMode", 0);

var autoconf = false;

// P1 with gamepad, but not present
if(p1control == "GAMEPAD" and !joy0exists)
{
    autoconf = true;
}
// P1 or P2 with gamepad, but no one present
if((p1control == "GAMEPAD" or p2control == "GAMEPAD") and !joy0exists)
{
    autoconf = true;
}
// P1 and P2 with gamepad, but not the two present
if(p1control == "GAMEPAD" and p2control == "GAMEPAD" and (!joy0exists or !joy1exists))
{
    autoconf = true;
}
// P1 with no controls
if(p1control == "NONE")
{
    autoconf = true;
}
if(p2control == "NONE")
{
    autoconf = true;
}
// P2 is none but, now can play
if((joy0exists or joy1exists) and p2control == "NONE")
{
    autoconf = true;
}

// Invalid/corrupted control value
if(p1control != "GAMEPAD" and p2control != "GAMEPAD" and p1control != "KEYBOARD" and p2control != "KEYBOARD"
   and p1control != "NONE" and p2control != "NONE")
{
    autoconf = true;
}

if(autoconf)
{
    // AUTO CONFIG
    if(joy0exists and joy1exists)
    {
        p1control = "GAMEPAD";
        p2control = "GAMEPAD";
    }
    
    if(joy0exists and !joy1exists)
    {
        p1control = "GAMEPAD";
        p2control = "KEYBOARD";
    }
    
    if(!joy0exists and joy1exists)
    {
        p1control = "KEYBOARD";
        p2control = "GAMEPAD";
    }
    
    if(!joy0exists and !joy1exists)
    {
        p1control = "KEYBOARD";
        p2control = "NONE";
    }
}

if(audio_disabled != "ON" and audio_disabled != "OFF")
{
    // Corrupted, set default
    audio_disabled = "ON";
}
ini_close();

if(audio_disabled == "OFF")
{
    audio_master_gain(0);
}
else
{
    audio_master_gain(1);
}

if(ARGENTRON)
{
    p1control = "KEYBOARD";
    p2control = "KEYBOARD";
}

SaveOptions();
