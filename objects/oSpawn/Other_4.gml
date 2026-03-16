// --- TELETRANSPORTAR PERSONAJE ---

// Buscamos si el personaje existe (como es persistente, debería estar ahí)
if (instance_exists(oPersonaje1)) {
    // Lo movemos a la posición de este objeto spawn
    oPersonaje1.x = x;
    oPersonaje1.y = y;
    
    // Resetear su velocidad para que no herede el impulso del nivel anterior
    oPersonaje1.vsp = 0;
    
    // Si quieres que en esta room específica mire hacia la derecha:
    oPersonaje1.facing = 1; 
}