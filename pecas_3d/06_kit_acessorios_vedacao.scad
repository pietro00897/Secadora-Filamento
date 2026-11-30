// ============================================================================
// PECA 06: Kit de Acabamento e Vedacao (Tudo em uma placa!)
// Material recomendado: PETG ou ABS (imprime sem suportes em ~40 min)
// Contem:
//   - 4x Tampoes para vedar os 4 furos internos dos pes (Ø30 mm flange)
//   - 1x Anel de Entrada Calibrada Ø14 mm (furo topo-direito da tampa)
//   - 1x Registro Giratorio (Damper) em 2 pecas para regular a saida superior
//   - 1x Clipe de parede para a sonda cilindrica do higrometro (Ø14.5 mm)
// ============================================================================
$fn = 64;

// 1. Tampao dos pes (4 unidades)
module tampao_pe() {
    cylinder(d = 34, h = 3.0);           // Flange superior que veda sobre o isopor
    translate([0, 0, 3.0])
        cylinder(d1 = 26.5, d2 = 25.0, h = 8.0); // Encaixe conico no furo da grade
}

// 2. Anel de entrada calibrada Ø14 mm (furo na tampa acima das fans 80mm)
module anel_entrada_14mm() {
    difference() {
        union() {
            cylinder(d = 34, h = 3.0);
            cylinder(d = 20, h = 16.0);
        }
        translate([0, 0, -1])
            cylinder(d = 14.0, h = 18.0);
    }
}

// 3a. Base do Registro Giratorio (cola ou encaixa sobre o anel branco existente da tampa)
module damper_base() {
    difference() {
        union() {
            cylinder(d = 56, h = 3.5);
            // Pino central de articulacao
            translate([0, 0, 3.5])
                cylinder(d = 6.0, h = 5.5);
        }
        // 2 janelas em setor circular (permitem variar de 0% a 100% ao girar a tampa)
        for (ang = [0, 180]) {
            rotate([0, 0, ang])
                translate([12, 0, -1])
                cylinder(d = 14, h = 6);
        }
    }
}

// 3b. Disco Giratorio do Registro (encaixa no pino central da base)
module damper_disco() {
    difference() {
        union() {
            cylinder(d = 54, h = 3.5);
            // Pegador lateral para girar com o dedo
            translate([24, -4, 0])
                cube([10, 8, 7]);
        }
        // Furo central de encaixe (0.4 mm folga)
        translate([0, 0, -1])
            cylinder(d = 6.4, h = 6);
        // 2 janelas correspondentes
        for (ang = [0, 180]) {
            rotate([0, 0, ang])
                translate([12, 0, -1])
                cylinder(d = 14, h = 6);
        }
    }
}

// 4. Clipe para sonda cilindrica do higrometro (Ø14.5 mm)
module clipe_higrometro() {
    difference() {
        union() {
            cube([24, 18, 3.5]); // Base plana (cola com fita dupla face / silicone na parede)
            translate([12, 9, 3.5])
                cylinder(d = 19.5, h = 14);
        }
        translate([12, 9, 2.5])
            cylinder(d = 14.8, h = 16);
        // Fenda de encaixe rapido
        translate([12 - 5, 9, 2.5])
            cube([10, 12, 16]);
    }
}

// Layout organizado na mesa (cabe em 165 x 135 mm)
for (i = [0:3]) {
    translate([20 + i * 40, 20, 0]) tampao_pe();
}
translate([25, 72, 0])  anel_entrada_14mm();
translate([82, 78, 0])  damper_base();
translate([145, 78, 0]) damper_disco();
translate([15, 110, 0]) clipe_higrometro();
