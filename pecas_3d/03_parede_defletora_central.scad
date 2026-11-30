// ============================================================================
// PECA 03: Parede Defletora Central (Separa Camara Quente dos Carreteis)
// Material recomendado: ABS (enrolar 2-3 camadas de papel aluminio na face da lampada)
// Dimensoes: 194 x 196 x 14 mm (imprime deitada sem suportes na AD5X)
// Nota: Os 45 mm inferiores tem vao aberto (166 mm) para passagem do ar para a rampa!
// ============================================================================
$fn = 48;

w = 194;          // Profundidade interna da caixa
h_total = 196;    // Altura total (do piso ate 40mm abaixo da tampa, permitindo retorno do ar)
plenum_h = 45;    // Vao inferior para saida do ar quente sob a grade dos carreteis
leg_w = 14;       // Largura das 2 pernas de apoio no piso
t = 4.5;          // Espessura robusta para nao empenar com calor

module parede_defletora() {
    difference() {
        union() {
            // Parede principal acima do plenum (Y = 45..196)
            translate([0, plenum_h, 0])
                cube([w, h_total - plenum_h, t]);

            // Duas pernas laterais apoiadas direto no piso da caixa (Y = 0..45)
            cube([leg_w, plenum_h + 4, t]);
            translate([w - leg_w, 0, 0])
                cube([leg_w, plenum_h + 4, t]);

            // 2 nervuras verticais de rigidez (lado dos carreteis)
            for (rx = [45, w - 51]) {
                translate([rx, plenum_h, t])
                    cube([6, h_total - plenum_h - 6, 4]);
            }

            // Aba de apoio para a Bandeja das 2x Ventoinhas 80 mm (lado da camara quente)
            // A 182 mm do piso (bate exato com a aba da Peca 02!)
            translate([4, 178, -10])
                cube([w - 8, 8, 10]);
        }

        // Canaleta pequena no pe da perna frontal para passagem da sonda NTC do W3001
        translate([w - leg_w + 3, -1, -1])
            cube([7, 10, t + 2]);
    }
}

// Orientacao de impressao: aba voltada para cima (sem suportes)
rotate([180, 0, 0])
    translate([0, -h_total, -t])
    parede_defletora();
