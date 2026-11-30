function scr_music() {
    if keyboard_check_pressed(ord("M")) {
        if global.music_p {

            audio_pause_sound(global.music_id);
            global.music_p = false;
        } else {

            audio_resume_sound(global.music_id);
            global.music_p = true;
        }
    }
    
    if !audio_is_playing(global.music_id) && !global.music_p {
        var decision = irandom_range(1, 2);
        var new_music;
        
        if decision == 1 {
            new_music = Music_game_panos;
        } else {
            new_music = Music_game_HAHA_THATS_IT;
        }
        

        global.music = new_music;
        global.music_id = audio_play_sound(new_music, 1, true);
        global.music_p = true;
    }
}