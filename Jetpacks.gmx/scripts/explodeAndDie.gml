// Explodes and die
if(self.style == "wall" or self.style == "metaenemy" or self.boss)
{
    doMExplosion();
}
else
{
    if(self.style == "flying_nuke")
    {
        doMExplosion_MEGA();
    }
    else
    {
        doAExplosion();
    }
}
instance_destroy();
