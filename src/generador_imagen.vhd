LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;

ENTITY generador_imagen IS
PORT (
vsync : in std_logic;
hctr : in std_logic_vector (10 downto 0); -- contador horizontal
vctr : in std_logic_vector (9 downto 0); -- contador vertical
blank : in std_logic; -- señal de blanqueo
clk50MHz : in std_logic; -- reloj principal
reset : in std_logic; -- reset global
nuevo_dato: in std_logic;
ps2_code: in std_logic_vector (7 downto 0);
R : out std_logic_vector (3 downto 0); -- Rojo
G : out std_logic_vector (3 downto 0); -- Verde
B : out std_logic_vector (3 downto 0); -- Azul
Display1 : out std_logic_vector (6 downto 0);
Display2 : out std_logic_vector (6 downto 0)
);
END generador_imagen;

ARCHITECTURE Behavioral OF generador_imagen IS
-- CONSTANTES
constant PIXELES_HORIZONTAL : integer := 1271;
constant PIXELES_VERTICAL : integer := 480;
constant TAM_MATRIZ_LETRA : integer := 10;
constant TAM_ARRAY_LETRAS : integer := 38;
constant TAM_PALABRA : integer := 15;
constant TAM_ARRAY_PALABRAS : integer := 4;
constant NUM_FILAS_TEXTO : integer := 15;
constant NUM_COLUMNAS_TEXTO : integer := TAM_PALABRA;
constant TAM_CELDA_VERTICAL : integer := PIXELES_VERTICAL / NUM_FILAS_TEXTO;
constant TAM_CELDA_HORIZONTAL : integer := PIXELES_HORIZONTAL / NUM_COLUMNAS_TEXTO;
constant TAM_PIXEL_VERTICAL : integer := TAM_CELDA_VERTICAL / TAM_MATRIZ_LETRA + 1;
constant TAM_PIXEL_HORIZONTAL : integer := TAM_CELDA_HORIZONTAL / TAM_MATRIZ_LETRA;
-- TIPOS DE DATOS
subtype t_numero_array_letras is integer range 0 to TAM_ARRAY_LETRAS - 1;
type t_matriz_letra is array (0 to TAM_MATRIZ_LETRA - 1, 0 to TAM_MATRIZ_LETRA - 1) of std_logic;
type t_array_letras is array (0 to TAM_ARRAY_LETRAS - 1) of t_matriz_letra;
type t_texto is array (0 to NUM_FILAS_TEXTO - 1, 0 to NUM_COLUMNAS_TEXTO - 1) of t_numero_array_letras;
type t_color is array (0 to 2) of std_logic_vector(3 downto 0);
type t_palabra is array (0 to TAM_PALABRA - 1) of t_numero_array_letras;
type t_array_palabras is array (0 to TAM_ARRAY_PALABRAS - 1) of t_palabra;
-- CARACTERES
constant matriz_letra_vacio : t_matriz_letra := (
  others => (others => '0')
);

constant matriz_letra_A : t_matriz_letra := (
  0 => "0001111000",
  1 => "0010000100",
  2 => "0100000010",
  3 => "0100000010",
  4 => "0111111110",
  5 => "0100000010",
  6 => "0100000010",
  7 => "0100000010",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_B : t_matriz_letra := (
  0 => "0111111000",
  1 => "0100000100",
  2 => "0100000100",
  3 => "0111111000",
  4 => "0100000100",
  5 => "0100000100",
  6 => "0100000100",
  7 => "0111111000",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_C : t_matriz_letra := (
  0 => "0011111000",
  1 => "0100000100",
  2 => "0100000000",
  3 => "0100000000",
  4 => "0100000000",
  5 => "0100000000",
  6 => "0100000100",
  7 => "0011111000",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_D : t_matriz_letra := (
  0 => "0111110000",
  1 => "0100001000",
  2 => "0100000100",
  3 => "0100000100",
  4 => "0100000100",
  5 => "0100000100",
  6 => "0100001000",
  7 => "0111110000",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_E : t_matriz_letra := (
  0 => "0111111100",
  1 => "0100000000",
  2 => "0100000000",
  3 => "0111111000",
  4 => "0100000000",
  5 => "0100000000",
  6 => "0100000000",
  7 => "0111111100",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_F : t_matriz_letra := (
  0 => "0111111100",
  1 => "0100000000",
  2 => "0100000000",
  3 => "0111111000",
  4 => "0100000000",
  5 => "0100000000",
  6 => "0100000000",
  7 => "0100000000",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_G : t_matriz_letra := (
  0 => "0011111000",
  1 => "0100000100",
  2 => "0100000000",
  3 => "0100111100",
  4 => "0100000100",
  5 => "0100000100",
  6 => "0100000100",
  7 => "0011111000",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_H : t_matriz_letra := (
  0 => "0100000100",
  1 => "0100000100",
  2 => "0100000100",
  3 => "0111111100",
  4 => "0100000100",
  5 => "0100000100",
  6 => "0100000100",
  7 => "0100000100",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_I : t_matriz_letra := (
  0 => "0011111000",
  1 => "0000100000",
  2 => "0000100000",
  3 => "0000100000",
  4 => "0000100000",
  5 => "0000100000",
  6 => "0000100000",
  7 => "0011111000",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_J : t_matriz_letra := (
  0 => "0001111100",
  1 => "0000010000",
  2 => "0000010000",
  3 => "0000010000",
  4 => "0100010000",
  5 => "0100010000",
  6 => "0100010000",
  7 => "0011100000",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_K : t_matriz_letra := (
  0 => "0100001000",
  1 => "0100010000",
  2 => "0100100000",
  3 => "0111000000",
  4 => "0100100000",
  5 => "0100010000",
  6 => "0100001000",
  7 => "0100000100",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_L : t_matriz_letra := (
  0 => "0100000000",
  1 => "0100000000",
  2 => "0100000000",
  3 => "0100000000",
  4 => "0100000000",
  5 => "0100000000",
  6 => "0100000000",
  7 => "0111111100",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_M : t_matriz_letra := (
  0 => "0100000100",
  1 => "0110001100",
  2 => "0101010100",
  3 => "0100000100",
  4 => "0100000100",
  5 => "0100000100",
  6 => "0100000100",
  7 => "0100000100",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_N : t_matriz_letra := (
  0 => "0100000100",
  1 => "0110000100",
  2 => "0101000100",
  3 => "0100100100",
  4 => "0100010100",
  5 => "0100001100",
  6 => "0100000100",
  7 => "0100000100",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_NN : t_matriz_letra := (
  0 => "0111101100",
  1 => "0000010000",
  2 => "0111000100",
  3 => "0101100100",
  4 => "0100110100",
  5 => "0100011100",
  6 => "0100001100",
  7 => "0100000100",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_O : t_matriz_letra := (
  0 => "0011111000",
  1 => "0100000100",
  2 => "0100000100",
  3 => "0100000100",
  4 => "0100000100",
  5 => "0100000100",
  6 => "0100000100",
  7 => "0011111000",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_P : t_matriz_letra := (
  0 => "0111111000",
  1 => "0100000100",
  2 => "0100000100",
  3 => "0111111000",
  4 => "0100000000",
  5 => "0100000000",
  6 => "0100000000",
  7 => "0100000000",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_Q : t_matriz_letra := (
  0 => "0011111000",
  1 => "0100000100",
  2 => "0100000100",
  3 => "0100000100",
  4 => "0100100100",
  5 => "0100010100",
  6 => "0100001100",
  7 => "0011111010",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_R : t_matriz_letra := (
  0 => "0111111000",
  1 => "0100000100",
  2 => "0100000100",
  3 => "0111111000",
  4 => "0100100000",
  5 => "0100010000",
  6 => "0100001000",
  7 => "0100000100",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_S : t_matriz_letra := (
  0 => "0011111000",
  1 => "0100000000",
  2 => "0100000000",
  3 => "0011111000",
  4 => "0000000100",
  5 => "0000000100",
  6 => "0100000100",
  7 => "0011111000",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_T : t_matriz_letra := (
  0 => "0111111100",
  1 => "0000100000",
  2 => "0000100000",
  3 => "0000100000",
  4 => "0000100000",
  5 => "0000100000",
  6 => "0000100000",
  7 => "0000100000",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_U : t_matriz_letra := (
  0 => "0100000100",
  1 => "0100000100",
  2 => "0100000100",
  3 => "0100000100",
  4 => "0100000100",
  5 => "0100000100",
  6 => "0100000100",
  7 => "0011111000",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_V : t_matriz_letra := (
  0 => "0100000100",
  1 => "0100000100",
  2 => "0100000100",
  3 => "0100000100",
  4 => "0100000100",
  5 => "0100000100",
  6 => "0010010000",
  7 => "0001100000",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_W : t_matriz_letra := (
  0 => "0100000100",
  1 => "0100000100",
  2 => "0100000100",
  3 => "0101010100",
  4 => "0101010100",
  5 => "0111111100",
  6 => "0100000100",
  7 => "0100000100",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_X : t_matriz_letra := (
  0 => "0100000010",
  1 => "0010000100",
  2 => "0001001000",
  3 => "0000110000",
  4 => "0000110000",
  5 => "0001001000",
  6 => "0010000100",
  7 => "0100000010",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_Y : t_matriz_letra := (
  0 => "0100000100",
  1 => "0010010000",
  2 => "0001100000",
  3 => "0000100000",
  4 => "0000100000",
  5 => "0000100000",
  6 => "0000100000",
  7 => "0000100000",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_letra_Z : t_matriz_letra := (
  0 => "0111111100",
  1 => "0000000100",
  2 => "0000001000",
  3 => "0000010000",
  4 => "0000100000",
  5 => "0001000000",
  6 => "0010000000",
  7 => "0111111100",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_barra : t_matriz_letra := (
  0 => "0000000000",
  1 => "0111111110",
  2 => "0000000000",
  3 => "0000000000",
  4 => "0000000000",
  5 => "0000000000",
  6 => "0000000000",
  7 => "0000000000",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_cabeza : t_matriz_letra := (
  0 => "0001111000",
  1 => "0011111100",
  2 => "0111111110",
  3 => "1111111111",
  4 => "1111111111",
  5 => "0111111110",
  6 => "0011111100",
  7 => "0001111000",
  8 => "0000000000",
  9 => "0000000000"
);

constant matriz_cuerpo1 : t_matriz_letra := (
  0 => "0000110000",
  1 => "1111111111",
  2 => "1111111111",
  3 => "1111111111",
  4 => "1111111111",
  5 => "1111111111",
  6 => "1111111111",
  7 => "1111111111",
  8 => "1111111111",
  9 => "1111111111"
);

constant matriz_cuerpo2 : t_matriz_letra := (
  0 => "1111111111",
  1 => "1111111111",
  2 => "1111111111",
  3 => "1111111111",
  4 => "1111111111",
  5 => "1111111111",
  6 => "1111111111",
  7 => "1111111111",
  8 => "1111111111",
  9 => "1111111111"
);

constant matriz_extremidad_izquierda : t_matriz_letra := (
  0 => "0000000000",
  1 => "0000000001",
  2 => "0000000011",
  3 => "0000000110",
  4 => "0000001100",
  5 => "0000011000",
  6 => "0000110000",
  7 => "0001100000",
  8 => "0011000000",
  9 => "0110000000"
);

constant matriz_extremidad_derecha : t_matriz_letra := (
  0 => "0000000000",
  1 => "1000000000",
  2 => "1100000000",
  3 => "0110000000",
  4 => "0011000000",
  5 => "0001100000",
  6 => "0000110000",
  7 => "0000011000",
  8 => "0000001100",
  9 => "0000000110"
);

constant matriz_horca_1 : t_matriz_letra := (
  0 => "0000000000",
  1 => "0000000000",
  2 => "0000000000",
  3 => "0000000000",
  4 => "0000000000",
  5 => "0000000000",
  6 => "1111111111",
  7 => "1111111111",
  8 => "1111111111",
  9 => "1111111111"
);

constant matriz_horca_2 : t_matriz_letra := (
  0 => "0001111000",
  1 => "0001111000",
  2 => "0001111000",
  3 => "0001111000",
  4 => "0001111000",
  5 => "0001111000",
  6 => "1111111111",
  7 => "1111111111",
  8 => "1111111111",
  9 => "1111111111"
);

constant matriz_horca_3 : t_matriz_letra := (
  0 => "0001111000",
  1 => "0001111000",
  2 => "0001111000",
  3 => "0001111000",
  4 => "0001111000",
  5 => "0001111000",
  6 => "0001111000",
  7 => "0001111000",
  8 => "0001111000",
  9 => "0001111000"
);

constant matriz_horca_4 : t_matriz_letra := (
  0 => "0000110000",
  1 => "0000110000",
  2 => "0000110000",
  3 => "0000110000",
  4 => "0000110000",
  5 => "0000110000",
  6 => "0000110000",
  7 => "0000110000",
  8 => "0000110000",
  9 => "0000110000"
);

constant array_letras : t_array_letras := (
  0  => matriz_letra_vacio,
  1  => matriz_letra_A,
  2  => matriz_letra_B,
  3  => matriz_letra_C,
  4  => matriz_letra_D,
  5  => matriz_letra_E,
  6  => matriz_letra_F,
  7  => matriz_letra_G,
  8  => matriz_letra_H,
  9  => matriz_letra_I,
  10 => matriz_letra_J,
  11 => matriz_letra_K,
  12 => matriz_letra_L,
  13 => matriz_letra_M,
  14 => matriz_letra_N,
  15 => matriz_letra_NN,
  16 => matriz_letra_O,
  17 => matriz_letra_P,
  18 => matriz_letra_Q,
  19 => matriz_letra_R,
  20 => matriz_letra_S,
  21 => matriz_letra_T,
  22 => matriz_letra_U,
  23 => matriz_letra_V,
  24 => matriz_letra_W,
  25 => matriz_letra_X,
  26 => matriz_letra_Y,
  27 => matriz_letra_Z,
  28 => matriz_barra,
  29 => matriz_cabeza,
  30 => matriz_cuerpo1,
  31 => matriz_cuerpo2,
  32 => matriz_extremidad_izquierda,
  33 => matriz_extremidad_derecha,
  34 => matriz_horca_1,
  35 => matriz_horca_2,
  36 => matriz_horca_3,
  37 => matriz_horca_4
);

constant palabra1 : t_palabra := (
	0 => 3,  -- C
	1 => 1,  -- A
	2 => 2,  -- B
	3 => 1,  -- A
	4 => 12, -- L
	5 => 12, -- L
	6 => 16, -- O
	7 => 0,
	8 => 0,
	9 => 0,
	10 => 0,
	11 => 0,
	12 => 0,
	13 => 0,
	14 => 0
);

constant palabra2 : t_palabra := (
	0 => 23,  -- V
	1 => 5,   -- E
	2 => 14,  -- N
	3 => 21,  -- T
	4 => 1,   -- A
	5 => 14,  -- N
	6 => 1,   -- A
	7 => 0,
	8 => 0,
	9 => 0,
	10 => 0,
	11 => 0,
	12 => 0,
	13 => 0,
	14 => 0
);

constant palabra3 : t_palabra := (
  0 => 20,  -- S
  1 => 9,   -- I
  2 => 20,  -- S
  3 => 21,  -- T
  4 => 5,   -- E
  5 => 13,  -- M
  6 => 1,   -- A
  7 => 0,
  8 => 0,
  9 => 0,
  10 => 0,
  11 => 0,
  12 => 0,
  13 => 0,
  14 => 0
);

constant palabra4 : t_palabra := (
  0 => 5,   -- E
  1 => 14,  -- N
  2 => 21,  -- T
  3 => 19,  -- R
  4 => 1,   -- A
  5 => 4,   -- D
  6 => 1,   -- A
  7 => 0, 8 => 0, 9 => 0, 10 => 0, 11 => 0, 12 => 0, 13 => 0, 14 => 0
);

constant array_palabras : t_array_palabras := (
	0 => palabra1,
	1 => palabra2,
	2 => palabra3,
	3 => palabra4
);
-- COLORES
constant color_blanco : t_color := (
	0 => "1111",
    1 => "1111",
    2 => "1111"
);
constant color_negro : t_color := (
	0 => "0000",
    1 => "0000",
    2 => "0000"
);
constant color_rojo : t_color := (
	0 => "1111",
    1 => "0000",
    2 => "0000"
);


-- SEÑALES
signal pixel_columna : integer range 1588 downto 0;
signal pixel_fila : integer range 524 downto 0;
signal color_r: std_logic_vector (3 downto 0);
signal color_g: std_logic_vector (3 downto 0);
signal color_b: std_logic_vector (3 downto 0);
signal tam_actual_palabra : integer := 7;
signal num_fallos : integer := 0;
signal fin_juego : std_logic := '0';
signal indice_palabra : integer := 0;
signal texto : t_texto := (
    0  => (0 => 0, 1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0, 6 => 0, 7 => 0, 8 => 0, 9 => 0, 10 => 0, 11 => 0, 12 => 0, 13 => 0, 14 => 0),
    1  => (0 => 0, 1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0, 6 => 0, 7 => 0, 8 => 0, 9 => 0, 10 => 0, 11 => 0, 12 => 0, 13 => 0, 14 => 0),
    2  => (0 => 28, 1 => 28, 2 => 28, 3 => 28, 4 => 28, 5 => 28, 6 => 28, 7 => 0, 8 => 0, 9 => 0, 10 => 0, 11 => 0, 12 => 0, 13 => 0, 14 => 0),
    3  => (0 => 0, 1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0, 6 => 0, 7 => 0, 8 => 0, 9 => 0, 10 => 0, 11 => 0, 12 => 0, 13 => 0, 14 => 0),
    4  => (0 => 0, 1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0, 6 => 0, 7 => 34, 8 => 34, 9 => 34, 10 => 34, 11 => 0, 12 => 0, 13 => 0, 14 => 0),
    5  => (0 => 0, 1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0, 6 => 0, 7 => 37, 8 => 0, 9 => 0, 10 => 36, 11 => 0, 12 => 0, 13 => 0, 14 => 0),
    6  => (0 => 0, 1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0, 6 => 0, 7 => 37, 8 => 0, 9 => 0, 10 => 36, 11 => 0, 12 => 0, 13 => 0, 14 => 0),
    7  => (0 => 0, 1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0, 6 => 0, 7 => 0, 8 => 0, 9 => 0, 10 => 36, 11 => 0, 12 => 0, 13 => 0, 14 => 0),
    8  => (0 => 0, 1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0, 6 => 0, 7 => 0, 8 => 0, 9 => 0, 10 => 36, 11 => 0, 12 => 0, 13 => 0, 14 => 0),
    9  => (0 => 0, 1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0, 6 => 0, 7 => 0, 8 => 0, 9 => 0, 10 => 36, 11 => 0, 12 => 0, 13 => 0, 14 => 0),
    10 => (0 => 0, 1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0, 6 => 0, 7 => 0, 8 => 0, 9 => 0, 10 => 36, 11 => 0, 12 => 0, 13 => 0, 14 => 0),
    11 => (0 => 0, 1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0, 6 => 0, 7 => 0, 8 => 0, 9 => 34, 10 => 35, 11 => 34, 12 => 0, 13 => 0, 14 => 0),
    12 => (0 => 0, 1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0, 6 => 0, 7 => 0, 8 => 0, 9 => 0, 10 => 0, 11 => 0, 12 => 0, 13 => 0, 14 => 0),
    13 => (0 => 0, 1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0, 6 => 0, 7 => 0, 8 => 0, 9 => 0, 10 => 0, 11 => 0, 12 => 0, 13 => 0, 14 => 0),
    14 => (0 => 0, 1 => 0, 2 => 0, 3 => 0, 4 => 0, 5 => 0, 6 => 0, 7 => 0, 8 => 0, 9 => 0, 10 => 0, 11 => 0, 12 => 0, 13 => 0, 14 => 0)
);

BEGIN
pixel_columna <= CONV_INTEGER(hctr);
pixel_fila <= CONV_INTEGER(vctr);

salida_colores: PROCESS(clk50MHz, reset, blank)
BEGIN
IF blank = '1' THEN
	IF reset = '1' THEN
		R <= "1111";
		G <= "0000";
		B <= "0000";
	ELSIF clk50MHz='1' AND clk50MHz'event THEN
		R <= color_r;
		G <= color_g;
		B <= color_b;
	END IF;
ELSE
	R <= "0000";
	G <= "0000";
	B <= "0000";
END IF;
END PROCESS salida_colores;

dibujar_texto: PROCESS(texto)
BEGIN
	IF array_letras(texto(integer(pixel_fila/TAM_CELDA_VERTICAL), integer(pixel_columna/TAM_CELDA_HORIZONTAL)))(integer((pixel_fila mod TAM_CELDA_VERTICAL)/TAM_PIXEL_VERTICAL), integer((pixel_columna mod TAM_CELDA_HORIZONTAL)/TAM_PIXEL_HORIZONTAL)) = '1' THEN
		if pixel_fila > 100 and pixel_fila < 400 then
			color_r <= color_rojo(0);
			color_g <= color_rojo(1);
			color_b <= color_rojo(2);
		else
			--se dibuja un caracter
			color_r <= color_blanco(0);
			color_g <= color_blanco(1);
			color_b <= color_blanco(2);
		end if;
	ELSE
		--se dibuja el fondo
		color_r <= color_negro(0);
		color_g <= color_negro(1);
		color_b <= color_negro(2);
	END IF;
END PROCESS dibujar_texto;

entrada_teclado: PROCESS(nuevo_dato)
variable break_code : std_logic := '0'; -- flag para cuando se detecta un break code
variable nuevo_caracter : std_logic;
variable indice_caracter : integer range TAM_ARRAY_LETRAS - 1 downto 0 := 0;
variable letra_acertada : std_logic;
variable num_fallos_temp : integer;
variable indice_palabra_temp : integer;
BEGIN
	IF (nuevo_dato'event AND nuevo_dato = '1') THEN
		nuevo_caracter := '0';
		
		IF break_code = '0' THEN
			case ps2_code is
				when x"1C" => indice_caracter := 1; nuevo_caracter := '1'; -- A
				when x"32" => indice_caracter := 2; nuevo_caracter := '1'; -- B
				when x"21" => indice_caracter := 3; nuevo_caracter := '1'; -- C
				when x"23" => indice_caracter := 4; nuevo_caracter := '1'; -- D
				when x"24" => indice_caracter := 5; nuevo_caracter := '1'; -- E
				when x"2B" => indice_caracter := 6; nuevo_caracter := '1'; -- F
				when x"34" => indice_caracter := 7; nuevo_caracter := '1'; -- G
				when x"33" => indice_caracter := 8; nuevo_caracter := '1'; -- H
				when x"43" => indice_caracter := 9; nuevo_caracter := '1'; -- I
				when x"3B" => indice_caracter := 10; nuevo_caracter := '1'; -- J
				when x"42" => indice_caracter := 11; nuevo_caracter := '1'; -- K
				when x"4B" => indice_caracter := 12; nuevo_caracter := '1'; -- L
				when x"3A" => indice_caracter := 13; nuevo_caracter := '1'; -- M
				when x"31" => indice_caracter := 14; nuevo_caracter := '1'; -- N
				--when x"0F" => indice_caracter := 15; nuevo_caracter := '1'; -- Ñ
				when x"44" => indice_caracter := 16; nuevo_caracter := '1'; -- O
				when x"4D" => indice_caracter := 17; nuevo_caracter := '1'; -- P
				when x"15" => indice_caracter := 18; nuevo_caracter := '1'; -- Q
				when x"2D" => indice_caracter := 19; nuevo_caracter := '1'; -- R
				when x"1B" => indice_caracter := 20; nuevo_caracter := '1'; -- S
				when x"2C" => indice_caracter := 21; nuevo_caracter := '1'; -- T
				when x"3C" => indice_caracter := 22; nuevo_caracter := '1'; -- U
				when x"2A" => indice_caracter := 23; nuevo_caracter := '1'; -- V
				when x"1D" => indice_caracter := 24; nuevo_caracter := '1'; -- W
				when x"22" => indice_caracter := 25; nuevo_caracter := '1'; -- X
				when x"35" => indice_caracter := 26; nuevo_caracter := '1'; -- Y
				when x"1A" => indice_caracter := 27; nuevo_caracter := '1'; -- Z

				when x"F0" => break_code := '1'; -- Tecla soltada
				when x"E0" => break_code := '1'; -- Tecla extendida
				when others => null;
			end case;
			
			if break_code = '0' and fin_juego = '0' then
			letra_acertada := '0';
			for i in 0 to TAM_PALABRA - 1 loop 
				if i < tam_actual_palabra and array_palabras(indice_palabra)(i) = indice_caracter then
					texto(1,i) <= indice_caracter;
					letra_acertada := '1';
				end if;
			end loop;
			
			num_fallos_temp := num_fallos;
			if letra_acertada = '0' then
				num_fallos_temp := num_fallos_temp + 1;
				
				case num_fallos_temp is
					when 2 => texto(7,7) <= 29;
					when 4 => texto(8,7) <= 30; texto(9,7) <= 31;
					when 6 => texto(8,6) <= 32;
					when 8 => texto(8,8) <= 33;
					when 10 => texto(10,6) <= 32;
					when 12 => texto(10,8) <= 33;
						fin_juego <= '1';
						texto(14,1) <= 6;
						texto(14,2) <= 9;
						texto(14,3) <= 14;
						
						texto(14,5) <= 4;
						texto(14,6) <= 5;
						texto(14,7) <= 12;
						
						texto(14,9) <= 10;
						texto(14,10) <= 22;
						texto(14,11) <= 5;
						texto(14,12) <= 7;
						texto(14,13) <= 16;
					when others => null;
				end case;
			else
				indice_palabra_temp := indice_palabra + 1;
				for i in 0 to TAM_PALABRA - 1 loop
					if i < tam_actual_palabra and texto(1,i) = 0 then
						indice_palabra_temp := indice_palabra;
					end if;
				end loop;
				
				if indice_palabra_temp /= indice_palabra then
					indice_palabra <= indice_palabra_temp;
					num_fallos_temp := 1;
					
					texto(7,7) <= 0;
					texto(8,7) <= 0;
					texto(9,7) <= 0;
					texto(8,6) <= 0;
					texto(8,8) <= 0;
					texto(10,6) <= 0;
					texto(10,8) <= 0;
					
					for i in 0 to TAM_PALABRA - 1 loop
						texto(1,i) <= 0;
					end loop;
				end if;
			end if;
			num_fallos<= num_fallos_temp;
			
			CASE num_fallos_temp mod 10 IS
				WHEN 0=> Display2<="0000001";
				WHEN 1=> Display2<="1001111";
				WHEN 2=> Display2<="0010010";
				WHEN 3=> Display2<="0000110";
				WHEN 4=> Display2<="1001100";
				WHEN 5=> Display2<="0100100";
				WHEN 6=> Display2<="0100000";
				WHEN 7=> Display2<="0001111";
				WHEN 8=> Display2<="0000000";
				WHEN 9=> Display2<="0001100";
				WHEN OTHERS=> Display2<="1111111";
			END CASE;
			
			CASE num_fallos_temp / 10 IS
				WHEN 0=> Display1<="0000001";
				WHEN 1=> Display1<="1001111";
				WHEN 2=> Display1<="0010010";
				WHEN 3=> Display1<="0000110";
				WHEN 4=> Display1<="1001100";
				WHEN 5=> Display1<="0100100";
				WHEN 6=> Display1<="0100000";
				WHEN 7=> Display1<="0001111";
				WHEN 8=> Display1<="0000000";
				WHEN 9=> Display1<="0001100";
				WHEN OTHERS=> Display1<="1111111";
			END CASE;
			end if;
		ELSE
			break_code := '0';
		END IF;
	END IF;
	
END PROCESS entrada_teclado;

END Behavioral;