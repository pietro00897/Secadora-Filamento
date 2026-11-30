// ============================================================================
// PECA 04: Bandeja Superior para 2x Ventoinhas 80 mm (ou 1x 80 mm + 1x 70 mm AVC)
// Material recomendado: ABS (imprime deitada sem suportes na AD5X)
// Dimensoes: 106 x 192 x 12 mm
// Apoia diretamente nas abas superiores das Pecas 02 e 03!
// ============================================================================
$fn = 64;

tray_x = 106;     // Encaixa entre o Defletor Central (Peca 03) e Escudo Direito (Peca 02)
tray_y = 192;     // Profundidade interna da caixa
t = 4.5;          // Espessura da bandeja
rib_h = 7.5;      // Nervuras de reforco nas bordas frontal e traseira

fan_y1 = 50;      // Centro da Fan 1 (80 mm)
fan_y2 = 142;     // Centro da Fan 2 (80 mm ou 70 mm AVC Ball Bearing)
fan_x  = tray_x / 2;

module fan_holes(cx, cy, spacing, hole_d) {
    for (dx = [-spacing/2, spacing/2]) {
        for (dy = [-spacing/2, spacing/2]) {
            translate([cx + dx, cy + dy, -1])
                cylinder(d = hole_d, h = t + rib_h + 2);
        }
    }
}

module bandeja_fans() {
    difference() {
        union() {
            // Placa horizontal principal
            cube([tray_x, tray_y, t]);

            // Duas nervuras longitudinais de rigidez (bordas frontal e traseira)
            cube([tray_x, 6, t + rib_h]);
            translate([0, tray_y - 6, 0])
                cube([tray_x, 6, t + rib_h]);
        }

        // Furo circular da Fan 1 (80 mm -> Ø77 mm) + 4 furos M4 (padrao 71.5 mm)
        translate([fan_x, fan_y1, -1])
            cylinder(d = 77, h = t + 2);
        fan_holes(fan_x, fan_y1, 71.5, 4.4);

        // Furo circular da Fan 2 (Ø77 mm) + furos M4 para 80 mm (71.5 mm) E 70 mm AVC (61.5 mm)
        translate([fan_x, fan_y2, -1])
            cylinder(d = 74, h = t + 2);
        fan_holes(fan_x, fan_y2, 71.5, 4.4);
        fan_holes(fan_x, fan_y2, 61.5, 4.4);

        // Passagem de cabos 12V das ventoinhas no canto traseiro direito
        translate([tray_x - 14, 6, -1])
            cube([15, 14, t + 2]);
    }
}

bandeja_fans();
