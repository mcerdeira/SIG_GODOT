if(!bossTime and !minibossTime)
{
    if(delayEnemy > 0)
    {
        delayEnemy -= 1 / room_speed;
        if(delayEnemy <= 0)
        {
            delayEnemy = 0;
        }
    }
    
    if(self.timeout <= 0)
    {
        if(self.timeoutT > 1.5)
        {
            self.timeoutT = self.timeoutT - 0.5;
        }
        else
        {
            self.timeoutT = 1.5;
        }
        self.timeout = self.timeoutT;
        spawnEnemies();
    }
    else
    {
        if(time == timeT)
        {
            self.timeout -= 1 / room_speed;
        }
        else
        {
            self.timeout -= 0.4 / room_speed;
        }
    }
    
    if(!showEnemyAnim)
    {
        var pla;            
        switch(level)
        {
            case 1:
                pla = 900;
                break;
            case 2:
                pla = 800;
                break;
            case 3:
                pla = 700;
                break;
            case 4:
                pla = 800;
                break;
            case 5:
                pla = 650;
                break;
            case 6:
                pla = 650;
                break;
        }   
        pla += 200;         

        if(irandom(pla) == 0)
        {
            spawnPlanet();
        }
    }
    
    if(!showEnemyAnim)
    {
        var en;
        switch(level)
        {
            case 1:
            case 2:
            case 3:
                en = 900;
                break;
            case 4:
                en = 500;
                break;
            case 5:
                en = 400;
                break;           
            case 6:
                en = 400;
                break; 
        }
        
        if(irandom(en) == 0)
        {
            showEnemyAnim = true;
        }
    }
    
    if(delayEnemy > 0)
    {
        showEnemyAnim = true;
    }
    
    if(showEnemyAnim)
    {
        var v = 500;
        if(delayEnemy > 0)
        {
            v = 200;
        }
        if(irandom(v) == 0)
        {
            showEnemyAnim = false;
            spawnFakeEnemies();
            spawnFakeEnemies_back(level);            
        }
    }
    else
    {
        var pla = 2000;
        if(irandom(pla) == 0)
        {
            spawnFakeEnemies_back(-1);
        }
    }
        
    if(!bossTime and !minibossTime)
    {
        if(time == timeT)
        {
            self.currentDuration += 1 / room_speed;
        }
        else
        {
            self.currentDuration += 0.3 / room_speed;
        }
    }
    
    if(self.currentDuration >= levelDuration and !bossDead and !bossTime)
    {
        // Boss-time
        bossTime = true;
        setBoss();
        with(game_music_ctrl) event_user(0);
        with(game_music_ctrl) event_user(4);
    }
    else if(self.currentDuration >= levelDuration / 2 and !minibossDead and !minibossTime)
    {  
        // Mini-boss time
        minibossTime = true;
        setminiBoss();
        with(game_music_ctrl) event_user(0);
        with(game_music_ctrl) event_user(4);
    }
}

if(GODMODE)
{
    if(keyboard_check_pressed(vk_space))
    {
        if(minibossTime or bossTime)
        {
            with(enemy_obj)
            {
                self.damage = 1000000000000000;
                self.life -= 10000000;
            }
            with(obj_rtype_outslay_head1)
            {
                self.damage = 1000000000000000;
                self.life -= 10000000;
            }
            with(dialog_cin) instance_destroy();
        }
    }
}
