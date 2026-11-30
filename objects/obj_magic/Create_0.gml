dano = 1;
spd = 3;
ini = x;
state = "down"
if global.magic_tam == 2{sprite_index = spr_magic}

if global.direction = "down"{state = "down"}
if global.direction = "up"{state = "up"}
if global.direction = "left"{state = "left"}
if global.direction = "right"{state = "right"}
if global.direction = "leftdown"{state = "leftdown"}
if global.direction = "rightup"{state = "rightup"}
if global.direction = "leftup"{state = "leftup"}
if global.direction = "rightdown"{state = "rightdown"}

global.magic_screen += 1;

alarm[0] = 60;