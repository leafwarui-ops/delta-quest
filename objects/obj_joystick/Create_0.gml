joystick = {
    finger: -1,
    x: 0,
    y: 0,
    anchorX: 0,
    anchorY: 0,
    maxdistance: 164
}

active = false;
// Define a área do joystick (lado esquerdo)
joy_area_left = 0;
joy_area_right = 400; // Largura da área do joystick
joy_area_top = 0;
joy_area_bottom = display_get_gui_height(); // Toda a altura