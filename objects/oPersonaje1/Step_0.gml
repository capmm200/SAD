// Step Event - oPersonaje1

// --- INPUT HORIZONTAL ---
var h = 0;
var right_pressed = keyboard_check(ord("D")) || keyboard_check(vk_right);
var left_pressed  = keyboard_check(ord("A")) || keyboard_check(vk_left);

if (right_pressed) h += 1;
if (left_pressed)  h -= 1;

// --- APLICAR MOVIMIENTO HORIZONTAL ---
if (h != 0) {
    x += h * velocidad_h; 
    facing = sign(h);
}

// --- DETECCIÓN SUELO ---
on_ground = place_meeting(x, y+1, oSolid) || place_meeting(x, y+1, oPlataforma1);

// --- TIMERS (coyote y buffer) ---
if (on_ground) {
    coyote_timer = coyote_time_max;
} else {
    coyote_timer = max(0, coyote_timer - 1);
}

if (keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_up)) {
    jump_buffer_timer = jump_buffer_max;
} else {
    jump_buffer_timer = max(0, jump_buffer_timer - 1);
}

// --- INICIAR SALTO ---
if ((keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_up)) && (on_ground || coyote_timer > 0)) {
    vsp = jump_initial;
    holding_jump = true;
    hold_time = 0;
    coyote_timer = 0;
    jump_buffer_timer = 0;
}

// --- MANTENER SALTO (hold) ---
if (holding_jump && (keyboard_check(ord("W")) || keyboard_check(vk_up))) {
    hold_time += 1;
    if (hold_time < hold_max && vsp < 0) {
        vsp += grav_hold;
    } else {
        holding_jump = false;
    }
} else {
    holding_jump = false;
}

// --- SOLTAR SALTO ---
if (keyboard_check_released(ord("W")) || keyboard_check_released(vk_up)) {
    holding_jump = false;
}

// --- APLICAR GRAVEDAD ---
if (!holding_jump) vsp += grav;

// --- SALTO POR JUMP BUFFER ---
if (jump_buffer_timer > 0 && on_ground && vsp == 0) {
    vsp = jump_initial;
    holding_jump = true;
    hold_time = 0;
    jump_buffer_timer = 0;
}

// --- MOVER VERTICAL Y COLISIONES ---
y += vsp;
if (place_meeting(x, y, oSolid) || place_meeting(x, y, oPlataforma1)) {
    while (place_meeting(x, y, oSolid) || place_meeting(x, y, oPlataforma1)) {
        y -= sign(vsp);
    }
    vsp = 0;
}

// --- DETECCIÓN FUERA DEL MAPA (FLUJO SIMPLIFICADO) ---
var margen = 100; 

if (x < -margen || x > room_width + margen || y > room_height + margen || y < -margen) {
    if (room == Level1) {
        room_goto(Level2);
    } 
    else if (room == Level2) {
        room_goto(GameOver);
    }
    else {
        room_restart();
    }
}

// --- LÓGICA DE ANIMACIÓN ---
if (estado_caida_inicio) {
    // Bloqueamos 'h' para que no se mueva mientras está en el estado de caída/sentado
    var h_anim = 0; 
    
    if (!on_ground) {
        sprite_index = sCaer;
        image_index = 0; 
        image_speed = 0;
    } else {
        sprite_index = sCaer;
        image_index = 1; 
        image_speed = 0;
        
        var input_levantarse = keyboard_check_pressed(ord("W")) || 
                               keyboard_check_pressed(vk_up) || 
                               keyboard_check_pressed(ord("A")) || 
                               keyboard_check_pressed(vk_left) || 
                               keyboard_check_pressed(ord("D")) || 
                               keyboard_check_pressed(vk_right);

        if (input_levantarse) {
            estado_caida_inicio = false;
            if (keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_up)) {
                vsp = jump_initial;
            }
        }
    }
} else {
    // --- ANIMACIONES NORMALES ---
    if (!on_ground) {
        sprite_index = sSalto;
        image_index = (vsp < 0) ? 0 : 1;
        image_speed = 0;
    } else {
        if (h != 0) {
            sprite_index = sCorrer;
            image_speed = 1; 
        } else {
            sprite_index = sPersonaje1; 
            image_index = 0;
            image_speed = 0;
        }
    }
}

// --- LIMITAR POSICIÓN HORIZONTAL ---
if (x < 0) x = 0;
if (x > room_width) x = room_width;
