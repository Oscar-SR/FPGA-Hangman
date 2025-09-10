LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;
ENTITY contador_vertical IS
PORT ( hsync : in std_logic; -- horizontal sync signal
             clk50MHz: in std_logic; -- main clock
             reset : in std_logic; -- global reset
             v_cuenta : out std_logic_vector (9 downto 0) );
END contador_vertical;

ARCHITECTURE comportamiento OF contador_vertical IS
SIGNAL v_cuenta_int : integer range 524 DOWNTO 0;
SIGNAL hsync_s, hsync_t_1, fa_hsync: std_logic; 
-- Se definen señales auxiliares para guardar los valores de hsync en los dos últimos pulsos de reloj (hsync_s y hsync_t_1) 
-- y otra para detectar cuando hsync sube de 0 a 1 (fa_hsync)
BEGIN
PROCESS (reset, clk50MHz, hsync_s, hsync_t_1) -- Detector del flanco de subida de hsync
BEGIN
IF reset = '1' THEN
    hsync_s <= '0';
    hsync_t_1 <= '0';
ELSIF clk50MHz = '1' AND clk50MHz'event THEN
    hsync_t_1 <= hsync_s;
    hsync_s <= hsync;
END IF;
fa_hsync <= hsync_s and not hsync_t_1;   -- Se activa cuando hsync_s=1 y hsync_t_1=0
END PROCESS;

PROCESS (fa_hsync,reset,v_cuenta_int,clk50MHz) -- Contador Vertical
BEGIN
IF reset = '1' THEN
    v_cuenta_int <= 0;
ELSIF clk50MHz='1' AND clk50MHz'event THEN
    IF fa_hsync = '1' THEN
        IF v_cuenta_int = 524 THEN 	-- Se reinicia el contador cada 525 barridos horizontales
             v_cuenta_int <= 0;
        ELSE
             v_cuenta_int <= v_cuenta_int + 1;
        END IF;
    END IF;
END IF;
END PROCESS;
v_cuenta <= CONV_STD_LOGIC_VECTOR (v_cuenta_int,  10);
END comportamiento;
