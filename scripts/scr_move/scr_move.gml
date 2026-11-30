function scr_move(){

k_left = (keyboard_check(vk_left) || keyboard_check(ord("A")));
k_right = (keyboard_check(vk_right) ||  keyboard_check(ord("D")));
k_down = (keyboard_check(vk_down) || keyboard_check(ord("S")));
k_up = (keyboard_check(vk_up) || keyboard_check(ord("W")));
k_z = (keyboard_check(ord("Z")) || keyboard_check(ord("K")));
k_run = (keyboard_check(ord("X")) || keyboard_check(ord("L")));


}