// ============================================================================
// PECA 05B: Modulo Esquerdo da Rampa Aerodinamica + Grade de Apoio dos Carreteis
// Material recomendado: PETG ou ABS (imprime sem suportes na AD5X)
// Dimensoes: 126 x 192 x 46 mm (encaixa na Peca 05A formando 252 x 192 mm)
// Posicao: encosta na parede esquerda interna da caixa
// ============================================================================
$fn = 48;

len_x = 126;
wid_y = 192;
rack_h = 46;
slat_t = 5.0;
ramp_h1 = 16.0;   // Altura na juncao central (X=len_x, casa exato com Peca 05A!)
ramp_h2 = 30.0;   // Altura no canto esquerdo (X=0, mantem 16 mm de canal pressurizado)

module modulo_plenum_esquerda() {
    difference() {
        union() {
            // 1. Continuacao da rampa aerodinamica (16 mm -> 30 mm)
            rotate([90, 0, 0])
                translate([0, 0, -wid_y])
                linear_extrude(height = wid_y)
                    polygon([
                        [0, 0],
                        [len_x, 0],
                        [len_x, ramp_h1],
                        [0, ramp_h2]
                    ]);

            // 2. Pilares de apoio da grade
            for (py = [0, wid_y - 8]) {
                for (px = [4, len_x/2 - 5, len_x - 14]) {
                    translate([px, py, 0])
                        cube([10, 8, rack_h - slat_t]);
                }
            }
            for (py = [42, 142]) {
                for (px = [6, len_x - 16]) {
                    translate([px, py, 0])
                        cube([10, 8, rack_h - slat_t]);
                }
            }

            // 3. Dois trilhos longitudinais
            for (py = [42, 142]) {
                translate([0, py, rack_h - slat_t - 6])
                    cube([len_x, 8, 6]);
            }

            // 4. Ripas transversais da grade superior
            for (rx = [4 : 24 : len_x - 12]) {
                translate([rx, 0, rack_h - slat_t])
                    cube([10, wid_y, slat_t]);
            }
        }

        // Furos receptores dos pinos de alinhamento da Peca 05A (com 0.4 mm folga)
        for (py = [46, 146]) {
            translate([len_x - 7, py, rack_h - slat_t - 3])
                rotate([0, 90, 0])
                cylinder(d = 5.0, h = 8);
        }
    }
}

modulo_plenum_esquerda();
