// ============================================================================
// PECA 01: Base / Chapa de Piso da Camara Quente + Pedestal Soquete E27 + Curva 45°
// Material recomendado: ABS (revestir a face superior com 2 camadas de papel aluminio)
// Dimensoes: 108 x 194 x 38 mm (cabe facil na mesa 200x200 da AD5X)
// Soquete E27 medido: Ø34.6 mm externo | 22 mm entre fios
// ============================================================================
$fn = 64;

plate_x = 108;      // X: largura da camara quente (entre defletor e escudo direito)
plate_y = 194;      // Y: profundidade interna da caixa (200mm - 6mm folga)
plate_t = 4.5;      // Espessura da chapa de piso
standoff_h = 5.0;   // Espacador inferior de 5 mm para isolar do isopor

// Soquete E27 de porcelana (medido pelo usuario)
socket_od = 34.6;
socket_clear = 0.8; // Folga para encaixe suave (+ aluminio fino se quiser)
cup_id = socket_od + socket_clear; // 35.4 mm
cup_wall = 4.0;
cup_od = cup_id + 2 * cup_wall;    // 43.4 mm
cup_h = 16.0;                      // Altura do copo de apoio acima da chapa
wire_spacing = 22.0;               // Distancia medida entre os 2 fios

// Posicao do centro do soquete (ligeiramente deslocado para esquerda da curva 45°)
sock_x = 46;
sock_y = plate_y / 2;

module base_camara_quente() {
    difference() {
        union() {
            // 1. Chapa de piso principal (elevada 5 mm pelos espacadores)
            translate([0, 0, standoff_h])
                cube([plate_x, plate_y, plate_t]);

            // 2. Seis espacadores inferiores de 5 mm (camara de ar sobre o isopor)
            for (sx = [6, plate_x/2 - 6, plate_x - 18]) {
                for (sy = [6, plate_y - 18]) {
                    translate([sx, sy, 0])
                        cube([12, 12, standoff_h]);
                }
            }

            // 3. Curva aerodinamica de 45° na borda direita (X = 80..108)
            // Redireciona o ar quente que desce das 2x fans 80mm suavemente para a esquerda!
            translate([plate_x - 28, 0, standoff_h + plate_t])
                rotate([90, 0, 0])
                translate([0, 0, -plate_y])
                linear_extrude(height = plate_y)
                    polygon([[0, 0], [28, 0], [28, 28]]);

            // 4. Copo / Pedestal integrado para o soquete E27 de porcelana
            translate([sock_x, sock_y, standoff_h + plate_t])
                cylinder(d = cup_od, h = cup_h);

            // Base de reforco sob o soquete (encosta no isopor apenas por 2 nervuras pequenas)
            translate([sock_x, sock_y, 0])
                cylinder(d = cup_od + 6, h = standoff_h);
        }

        // Furo interno do copo para encaixar o soquete E27 (Ø35.4 mm)
        translate([sock_x, sock_y, standoff_h + plate_t])
            cylinder(d = cup_id, h = cup_h + 2);

        // 2 rasgos laterais opostos para saida dos fios do soquete (22 mm entre fios)
        translate([sock_x - 4, sock_y - cup_od/2 - 2, standoff_h + plate_t + 1])
            cube([8, cup_od + 4, cup_h + 2]);

        // 2 furos passantes de 7 mm no fundo do copo para os 2 fios (espacamento 22 mm)
        for (dy = [-wire_spacing/2, wire_spacing/2]) {
            translate([sock_x, sock_y + dy, -1])
                cylinder(d = 7.0, h = standoff_h + plate_t + 3);
        }

        // 2 furos M3 opcionais no fundo do copo (para parafusar o soquete se desejar)
        for (dx = [-9.5, 9.5]) {
            translate([sock_x + dx, sock_y, -1])
                cylinder(d = 3.6, h = standoff_h + plate_t + 3);
        }

        // Canaleta inferior sob a chapa levando os fios do soquete ate a borda traseira (Y=0)
        translate([sock_x - 7, -1, -1])
            cube([14, sock_y + 16, standoff_h + 1.5]);

        // Canaleta lateral de saida para parede direita traseira (X=plate_x, Y=12)
        translate([sock_x - 7, 4, -1])
            cube([plate_x - sock_x + 10, 14, standoff_h + 1.5]);
    }
}

base_camara_quente();
