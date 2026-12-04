if(self.gun == "jedi")
{
    if(self.jedirelease == false)
    {
        self.jedirelease = true;
        with(self.sword) event_user(14);
    }
}
else
{
    if(self.shootflag == true)
    {
        if(self.supershoottime <= 0)
        {
            if(!gameover)
            {
                if(self.gun == "machinegun")
                {
                    self.permashoot = 1.5;
                }
                superShoot(self, self.gun);
            }
            with(self.chargeinst1) instance_destroy();
            with(self.chargeinst2) instance_destroy();
            self.chargexp = false;
            if(!gameover)
            {
                if(time == timeT)
                {
                    x -= 40;
                }
            }
            self.movex = true;
        }
        else
        {
            self.chargexp = false;   
            if(!gameover)
            {
                Shoot(self, self.gun);
            }
        }
        self.supershoottime = self.supershoottimeT;
        self.shootflag = false;
    }
}
