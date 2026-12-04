self.xdiff = self.x - self.parent.x;
self.ydiff = self.y - self.parent.y;
// Ajust
if(self.ydiff > 0)
{
    image_angle = irandom(10) + 5;
}
else
{
    image_angle = (irandom(10) + 5) * -1
}
self.xdiff += choose(5, 6, 7, 8, 9);
