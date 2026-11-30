function scr_move_mobile()
{
    // Controles de teclado
    k_left = keyboard_check(vk_left) || keyboard_check(ord("A"));
    k_right = keyboard_check(vk_right) || keyboard_check(ord("D"));
    k_up = keyboard_check(vk_up) || keyboard_check(ord("W"));
    k_down = keyboard_check(vk_down) || keyboard_check(ord("S"));
    
    // Controles do joystick
    if (instance_exists(obj_joystick) && obj_joystick.joystick.finger != -1)
    {
        var joy = obj_joystick.joystick;
        var dx = joy.x - joy.anchorX;
        var dy = joy.y - joy.anchorY;
        
        // Deadzone de 15 pixels
        if (dx < -25) k_left = true;
        if (dx > 25) k_right = true;
        if (dy < -50) k_up = true;
        if (dy > 50) k_down = true;
    }
    
    // Botões de ação
    var _gw = display_get_gui_width();
	var _gh = display_get_gui_height();
	k_virtual_z = virtual_key_add(_gw - 320, _gh - 200, 128, 128, ord("Z"));
	k_virtual_x = virtual_key_add( _gw - 100, _gh - 250, 128, 128, ord("X"));
	k_virtual_pause =  virtual_key_add( _gw - 170, 15, 128, 128, vk_escape);
    k_z = keyboard_check(ord("Z")) || keyboard_check(ord("K")) and k_virtual_z;
    k_run = keyboard_check(ord("X")) || keyboard_check(ord("L"));
}
	