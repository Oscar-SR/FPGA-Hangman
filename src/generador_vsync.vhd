LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;
ENTITY generador_vsync IS
PORT ( v_cuenta : in std_logic_vector (9 DOWNTO 0);
             clk50MHz : in std_logic;
             reset : in std_logic;
             vsync : out std_logic);
END generador_vsync;

ARCHITECTURE comportamiento OF generador_vsync IS
signal v_cuenta_int : integer range 524 DOWNTO 0;
BEGIN
v_cuenta_int <= CONV_INTEGER (v_cuenta);
PROCESS (clk50MHz,reset,v_cuenta_int)
BEGIN
IF reset = '1' THEN
   vsync <= '1';
ELSIF clk50MHz='1' AND clk50MHz'event THEN
   IF (v_cuenta_int >= 489) AND (v_cuenta_int <= 490) THEN -- Pulso a 0 entre las líneas 490 y 491
       vsync <= '0';
   ELSE
       vsync <= '1'; 
   END IF;
END IF;
END PROCESS;
END comportamiento;
