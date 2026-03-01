// --- PASAR AL SIGUIENTE NIVEL ---

// Comprobamos si existe una habitación después de la actual en el Asset Browser
if (room_exists(room_next(room))) {
    room_goto_next(); 
} else {
    // Si no hay más niveles, enviamos al GameOver o al inicio
    room_goto(GameOver); 
}