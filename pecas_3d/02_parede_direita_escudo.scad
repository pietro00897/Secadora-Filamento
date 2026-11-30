// ============================================================================
// PECA 02: Placa Protetora da Parede Direita (Espacada 6 mm do Isopor)
// Material recomendado: ABS (enrolar 2-3 camadas de papel aluminio na face frontal)
// Dimensoes: 194 x 196 x 12 mm (imprime deitada sem suportes na AD5X)
// ============================================================================
$fn = 48;

w = 194;          // Profundidade interna (Z da caixa)
h = 196;          // Altura (apoia sobre a curva de 45° da base ate a bandeja das fans)
t = 3.5;          // Espessura da placa
standoff = 6.0;   // Folga de ar de 6 mm entre o escudo e o isopor direito

module parede_direita_escudo() {
    difference() {
        union() {
            // Placa principal
            cube([w, h, t]);

            // 6 espacadores traseiros de 6 mm (encostam no isopor mantendo camara de ar)
            for (sx = [10, w/2 - 7, w - 24]) {
                for (sy = [10, h - 24]) {
                    translate([sx, sy, -standoff])
                        cube([14, 14, standoff]);
                }
            }

            // Aba superior de apoio para a Bandeja das 2x Ventoinhas 80 mm (face interna +Z)
            // Posicionada a 182 mm da base da placa (~Y=+78 na caixa)
            translate([4, h - 14, t])
                cube([w - 8, 8, 10]);
        }

        // Recorte passa-cabo no canto traseiro inferior para fios 12V e AC
        translate([2, -1, -standoff - 1])
            cube([16, 18, standoff + t + 2]);
    }
}

// Orientacao pronta para impressao (deitada com espacadores para cima)
rotate([180, 0, 0])
    translate([0, -h, -t])
    parede_direita_escudo();
