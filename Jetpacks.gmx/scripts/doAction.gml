// argument0: action self.pos
// argument1: menu area

if(argument1 == "main")
{
    switch(argument0)
    {
        case 0: // Start
            BOSSCHALLENGE = false;
            room_goto(Intro);
            break;
        case 1: // Options
            LoadOptions();
            if(!ARGENTRON)
            {
                room_goto(Options);
            }
            break;
        case 2: // Credits
            room_goto(Credits);
            break;
        case 3: // Stats
            room_goto(Stats);
            break;
        case 4: // Boss Mode
            if(BOSSCHALLENGEMODE)
            {
                BOSSCHALLENGE = true;
                room_goto(ControllerSC);
            }
            break;
        case 5: // Quit
            SaveOptions();
            game_end();
            break;   
    }
}
else if (argument1 == "ingame")
{
    switch(argument0)
    {
        case 0: // Resume / Restart
            if(pause)
            {
                pause = false;
                background_hspeed[1] = backgroundspeed;
                background_hspeed[2] = backgroundspeed2;
            }
            else if (gameover)
            {
                room_restart();
            }
            break;
        case 1: // Quit
            timeplayed += self.totalgametime;
            Ttimestoped += timestoped;
            fakepause = false;
            room_goto(Splash);
            break;
    }
}
else
{
    switch(argument0)
    {
        case 0: // Music
            self.value[argument0] = switchValue(self.value[argument0]);
            self.ctrlswitch = false;
            audio_disabled = self.value[0];
            if(audio_disabled == "OFF")
            {
                audio_master_gain(0);
            }
            else
            {
                audio_master_gain(1);
            }
            break;
        case 1: // P1 control
            self.value[argument0] = switchValue(self.value[argument0]);
            self.ctrlswitch = false;
            p1control = self.value[1];
            break;
        case 2: // P2 control
            if(!joy0exists and !joy1exists)
            {
                self.value[argument0] = "NONE";
                self.ctrlswitch = false;
                p2control = "NONE";
            }
            else
            {
                self.value[argument0] = switchValue(self.value[argument0]);   
                self.ctrlswitch = false;
                p2control = self.value[2];
            }
            break;
        case 3: // Back
            SaveOptions();
            LoadOptions();
            fakepause = false;
            room_goto(Splash);
            break;   
    }
}
