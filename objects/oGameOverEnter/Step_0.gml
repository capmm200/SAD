// Reiniciar juego con Enter
if (keyboard_check_pressed(vk_enter)) {
    // Importante: Si el personaje es persistente, hay que resetearlo
    if (instance_exists(oPersonaje1)) {
        instance_destroy(oPersonaje1);
    }
    room_goto(Level1); 
}