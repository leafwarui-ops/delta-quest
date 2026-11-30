// Desenha a área do joystick (apenas para debug)
draw_set_color(c_white);
draw_set_alpha(0);
draw_rectangle(joy_area_left, joy_area_top, joy_area_right, joy_area_bottom, false);
draw_set_alpha(0.3);
draw_circle(joystick.anchorX, joystick.anchorY, joystick.maxdistance, false);
draw_set_alpha(1);

// Desenha joystick se ativo
if (joystick.finger != -1)
{
    // Base
    draw_set_color(c_gray);
    draw_circle(joystick.anchorX, joystick.anchorY, 30, false);
    
    // Handle
    draw_set_color(c_white);
    draw_circle(joystick.x, joystick.y, 20, true);
}

// Debug text
draw_set_color(c_white);

if (joystick.finger != -1)
{
    var dx = joystick.x - joystick.anchorX;
    var dy = joystick.y - joystick.anchorY;
}