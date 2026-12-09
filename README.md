# Secadora de Filamento 3D (Caixa de Isopor 44×25×35 cm)

Projeto completo (simulador 3D WebGL + peças paramétricas OpenSCAD/STL) para transformar uma caixa de isopor (`38×20×28 cm` internos) com lâmpada cerâmica **Nomoy Pet ND-13 40 W**, ventoinhas **12 V**, controlador **W3001** e **higrômetro com sonda** em uma secadora de filamento de alta eficiência (até 3 carretéis de 1 kg).

> **In English:** a filament dryer built from a styrofoam box. A 40 W ceramic
> heat lamp is switched by a W3001 thermostat with an NTC probe, two 12 V fans
> push the hot air through a baffle into the spool bay, and a hygrometer tracks
> humidity. Includes parametric OpenSCAD parts, ready-to-print STLs and a WebGL
> simulator of the assembly and airflow.

## Como funciona

- **Aquecimento:** lâmpada cerâmica de 40 W num soquete E27, ligada e desligada
  pelo controlador **W3001**, que lê a temperatura por uma sonda NTC presa logo
  depois do defletor.
- **Circulação:** duas ventoinhas de 80 mm e 12 V, com fonte de 12 V, empurram o
  ar quente para baixo, pelo plenum, até a baia dos carretéis.
- **Controle de umidade:** higrômetro com sonda na baia e um registro giratório na
  saída de ar.
- **Alvos de temperatura no simulador:** PLA 50 °C, PETG 65 °C e ABS 75 °C.
- **Ferramentas:** peças paramétricas em OpenSCAD, impressas numa FlashForge AD5X,
  e um simulador 3D em WebGL (`index.html`) para conferir montagem, fiação e fluxo.

## Visualizador 3D Interativo
Abra [index.html](./index.html) no navegador para inspecionar a montagem mecânica, blindagem em U, cabos e simulação de fluxo de ar.

## Peças 3D para Impressão (Mesa ≥ 200×200 mm — FlashForge AD5X)

Todas as peças estão em [`pecas_3d/`](./pecas_3d/) (`.scad` editáveis + `.stl` prontos para fatiar):

| # | Arquivo STL | Material | Dimensões (mm) | Função |
|---|---|---|---|---|
| 01 | `01_base_camara_quente_e27.stl` | **ABS** | 108 × 194 × 38 | Piso da câmara quente (espaçado 5 mm) + curva 45° + copo do soquete E27 (Ø34,6 mm / 22 mm entre fios) |
| 02 | `02_parede_direita_escudo.stl` | **ABS** | 194 × 196 × 12 | Escudo da parede direita (espaçadores de 6 mm do isopor) + aba de apoio das ventoinhas |
| 03 | `03_parede_defletora_central.stl` | **ABS** | 194 × 196 × 14 | Parede defletora central (vão inferior 45 mm para plenum) + aba de apoio das ventoinhas |
| 04 | `04_bandeja_2x_fan_80mm.stl` | **ABS** | 106 × 192 × 12 | Bandeja horizontal para 2× fans 80 mm (ou 1× 80 mm + 1× 70 mm AVC Ball Bearing) |
| 05a | `05a_rampa_grade_direita.stl` | **PETG / ABS** | 126 × 192 × 46 | Metade direita da rampa aerodinâmica + grade de apoio + clipe da sonda NTC (W3001) |
| 05b | `05b_rampa_grade_esquerda.stl` | **PETG / ABS** | 126 × 192 × 46 | Metade esquerda da rampa aerodinâmica + grade de apoio (encaixa na 05a) |
| 06 | `06_kit_acessorios_vedacao.stl` | **PETG / ABS** | 165 × 135 × 18 | 4× tampões dos pés + anel de entrada Ø14 mm + registro giratório da saída + clipe do higrômetro |

### Configurações recomendadas de impressão
- **Camada**: 0,20 mm ou 0,24 mm | **Paredes**: 3 perímetros | **Preenchimento**: 20–25% Gyroid
- **Suportes**: **Não precisa** (todas as peças já estão orientadas para imprimir direto na mesa!)
- **ABS**: usar *brim* de 5 mm e câmara fechada na AD5X para evitar empenamento nas placas de 194 mm.

## Montagem Rápida
1. **Vedação dos pés**: encaixe os 4 tampões da peça `06` nos furos internos da base.
2. **Blindagem com Papel Alumínio**: enrole **2–3 camadas de papel alumínio** (lado brilhante voltado para a lâmpada) sobre a face superior da `01`, face frontal da `02` e face direita da `03`.
3. **Torre Térmica (direita)**: encaixe a `01` no piso direito (com o soquete E27 no copo e fios passando pela canaleta inferior), apoie a `02` na parede direita e a `03` no centro, e apoie a `04` (com as 2 ventoinhas parafusadas soprando **para baixo**) sobre as abas superiores.
4. **Baia dos Carretéis (esquerda)**: conecte `05a` + `05b` e apoie no piso esquerdo.
5. **Sensores e Tampa**: encaixe a sonda NTC do **W3001** no clipe da `05a`, o clipe + sonda do **higrômetro** no canto superior esquerdo interno, o anel Ø14 mm no topo direito da tampa (acima das ventoinhas) e o registro giratório sobre a saída esquerda (deixe ~30% aberto).
