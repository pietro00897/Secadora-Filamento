// ============================================================================
// PECA 05A: Modulo Direito da Rampa Aerodinamica + Grade de Apoio dos Carreteis
// Material recomendado: PETG ou ABS (imprime em pe ou deitada sem suportes!)
// Dimensoes: 126 x 192 x 46 mm (cabe na mesa 200x200 da AD5X)
// Posicao: encosta no Defletor Central (lado direito da baia dos carreteis)
// Inclui: Clipe integrado para a sonda NTC metalica do W3001!
// ============================================================================
$fn = 48;

len_x = 126;      // Metade direita dos 252 mm da baia dos carreteis
wid_y = 192;      // Profundidade interna da caixa
rack_h = 46;      // Altura total ate o topo das ripas de apoio dos carreteis
slat_t = 5.0;     // Espessura das ripas superiores
ramp_h0 = 3.0;    // Altura da rampa na entrada (X=len_x, lado do defletor)
ramp_h1 = 16.0;   // Altura da rampa na juncao central (X=0)

module modulo_plenum_direita() {
    difference() {
        union() {
            // 1. Rampa aerodinamica inferior (afunila o plenum da direita -> esquerda)
            rotate([90, 0, 0])
                translate([0, 0, -wid_y])
                linear_extrude(height = wid_y)
                    polygon([
                        [0, 0],
                        [len_x, 0],
                        [len_x, ramp_h0],
                        [0, ramp_h1]
                    ]);

            // 2. Paredes laterais vazadas / pilares de apoio da grade (Y = 0..8 e Y = 184..192)
            for (py = [0, wid_y - 8]) {
                for (px = [4, len_x/2 - 5, len_x - 14]) {
                    translate([px, py, 0])
                        cube([10, 8, rack_h - slat_t]);
                }
            }
            // Pilares centrais sob os trilhos dos carreteis (Y = 42 e Y = 142)
            for (py = [42, 142]) {
                for (px = [6, len_x - 16]) {
                    translate([px, py, 0])
                        cube([10, 8, rack_h - slat_t]);
                }
            }

            // 3. Dois trilhos longitudinais de reforco sob os carreteis
            for (py = [42, 142]) {
                translate([0, py, rack_h - slat_t - 6])
                    cube([len_x, 8, 6]);
            }

            // 4. Ripas transversais da grade superior (permitem fluxo livre para cima!)
            for (rx = [4 : 24 : len_x - 12]) {
                translate([rx, 0, rack_h - slat_t])
                    cube([10, wid_y, slat_t]);
            }

            // 5. Clipe integrado para a sonda NTC metalica do W3001 (Ø4.5 mm)
            // Posicionado perto da entrada do 1o carretel (X = len_x - 18, Y = 146)
            translate([len_x - 20, 142, rack_h])
                cube([14, 12, 10]);

            // 6. Dois pinos de alinhamento para encaixar na Peca 05B (X = 0)
            for (py = [46, 146]) {
                translate([-6, py, rack_h - slat_t - 3])
                    rotate([0, 90, 0])
                    cylinder(d = 4.6, h = 6);
            }
        }

        // Furo + fenda de encaixe rapido da sonda NTC (Ø4.8 mm)
        translate([len_x - 21, 148, rack_h + 5.5])
            rotate([0, 90, 0])
            cylinder(d = 4.8, h = 16);
        translate([len_x - 21, 146.5, rack_h + 7])
            cube([16, 3.0, 5]);
    }
}

modulo_plenum_direita();
