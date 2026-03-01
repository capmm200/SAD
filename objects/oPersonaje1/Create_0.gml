// --- VARIABLES DE ESTADO ---
estado_caida_inicio = false; 
on_ground = false;
facing = 1;
h = 0; // Inicializamos h para que no dé error

// --- FÍSICA Y MOVIMIENTO ---
velocidad_h = 3.0;
grav = 0.7;
grav_hold = 0.22;
vsp = 0;

// --- SALTO ---
jump_initial = -5;
hold_time = 0;
hold_max = game_get_speed(gamespeed_fps) * 1.0; 
holding_jump = false;

// --- MEJORA DE FEELING ---
coyote_time_max = round(game_get_speed(gamespeed_fps) * 0.12);
coyote_timer = 0;
jump_buffer_max = round(game_get_speed(gamespeed_fps) * 0.12);
jump_buffer_timer = 0;

// --- CONFIGURACIÓN VISUAL ---
sprite_index = sPersonaje1;
image_speed = 0;
debug_show_input = false;