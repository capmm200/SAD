// Evento Draw - oPersonaje1

// Dibujamos el sprite manualmente usando 'facing' para el giro
// Esto ignora el image_xscale automático y evita el estiramiento
draw_sprite_ext(
    sprite_index, 
    image_index, 
    x, 
    y, 
    facing,      // 1 (derecha) o -1 (izquierda)
    1,           // Escala Y (siempre 1)
    0,           // Rotación
    c_white,     // Color
    1            // Opacidad
);