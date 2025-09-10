LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;
ENTITY contador_horizontal IS
PORT ( clk50MHz : in std_logic; -- reloj principal
              reset : in std_logic; -- reset global
              h_cuenta : out std_logic_vector (10 downto 0));
END contador_horizontal;
ARCHITECTURE comportamiento OF contador_horizontal IS
SIGNAL h_cuenta_int : integer range 0 to 1588;
BEGIN
PROCESS (clk50MHz, reset, h_cuenta_int)
BEGIN
IF reset = '1' THEN
   h_cuenta_int <= 0;
ELSIF clk50MHz='1' AND clk50MHz'event THEN
   -- Se aumenta el contador a cada subida del pulso de reloj
   IF h_cuenta_int = 1588 THEN --Cuando llegamos al final de la cuenta se reajusta a cero
      h_cuenta_int <= 0;
   ELSE
      h_cuenta_int <= h_cuenta_int + 1; -- incrementa la cuenta
   END IF;
END IF;
END PROCESS;
-- Convierte h_cuenta_int en tipo std_logic_vector de XX+1 bits y se asigna a la salida
h_cuenta <= CONV_STD_LOGIC_VECTOR (h_cuenta_int, 11); 
END comportamiento;
