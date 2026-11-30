// Verifica toques pressionados
for (var i = 0; i < 5; i++)
{
    if (device_mouse_check_button_pressed(i, mb_left))
    {
        if (joystick.finger == -1)
        {
            var touchX = device_mouse_x_to_gui(i);
            var touchY = device_mouse_y_to_gui(i);
            
            // VERIFICA SE O TOQUE ESTÁ NA ÁREA DO JOYSTICK (LADO ESQUERDO)
            if (touchX >= joy_area_left && touchX <= joy_area_right &&
                touchY >= joy_area_top && touchY <= joy_area_bottom)
            {
                joystick.finger = i;
                joystick.anchorX = touchX;
                joystick.anchorY = touchY;
                joystick.x = joystick.anchorX;
                joystick.y = joystick.anchorY;
                active = true;
                break;
            }
        }
    }
}

// Atualiza posição se está ativo
if (joystick.finger != -1)
{
    if (device_mouse_check_button(joystick.finger, mb_left))
    {
        joystick.x = device_mouse_x_to_gui(joystick.finger);
        joystick.y = device_mouse_y_to_gui(joystick.finger);
        
        // Limita distância
        var dx = joystick.x - joystick.anchorX;
        var dy = joystick.y - joystick.anchorY;
        var dist = point_distance(0, 0, dx, dy);
        
        if (dist > joystick.maxdistance)
        {
            var angle = point_direction(0, 0, dx, dy);
            joystick.x = joystick.anchorX + lengthdir_x(joystick.maxdistance, angle);
            joystick.y = joystick.anchorY + lengthdir_y(joystick.maxdistance, angle);
        }
    }
    else
    {
        // Soltou o dedo
        joystick.finger = -1;
        joystick.x = joystick.anchorX;
        joystick.y = joystick.anchorY;
        active = false;
    }
}