self.ghost_ini_x = x;
self.ghost_ini_y = y;
self.ghost_delay_total = 0.01;
self.ghost_delay = 0;
self.spr_trail_total = 50; // Length of the trail
for (i=0; i<self.spr_trail_total; i+=1) // Set i to 0 then increment i 20 times in the same step; create each trail section
{
  self.spr_trail_x[i] = x; // X
  self.spr_trail_y[i] = y; // Y
}
self.spr_trail_num = 0; // Counter index
