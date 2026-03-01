// --- CONTROLADOR DE MÚSICA POR NIVELES ---

var musica_que_deberia_sonar = -1;

// 1. Asignar la canción según la Room actual
if (room == START)    musica_que_deberia_sonar = MenuMusic;
if (room == Level1)   musica_que_deberia_sonar = Nivel1MusicRunner;
if (room == Level2)   musica_que_deberia_sonar = Unconfortable;
if (room == GameOver) musica_que_deberia_sonar = hope;

// 2. Lógica de reproducción (Evita que la música se reinicie cada segundo)
if (musica_que_deberia_sonar != -1) {
    
    // Si la canción que debería sonar NO se está reproduciendo actualmente...
    if (!audio_is_playing(musica_que_deberia_sonar)) {
        
        // Detenemos cualquier música anterior para que no se solapen
        audio_stop_all();
        
        // Reproducimos la nueva canción (loop = true para que se repita)
        // El '10' es la prioridad, el 'true' es para que sea infinito
        audio_play_sound(musica_que_deberia_sonar, 10, true);
    }
}