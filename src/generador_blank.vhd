LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;
ENTITY generador_blank IS
PORT ( hctr : in std_logic_vector (10 downto 0);
vctr : in std_logic_vector (9 downto 0);
blank : out std_logic
);
END generador_blank;


ARCHITECTURE Behavioral OF generador_blank IS
signal hctr_int : integer range 1588 downto 0;
signal vctr_int : integer range 524 downto 0;
BEGIN
hctr_int <= CONV_INTEGER (hctr);
vctr_int <= CONV_INTEGER (vctr);
PROCESS (hctr_int,vctr_int) -- Circuito combinacional que genera el blank horizontal y el vertical (blank se activa con 0)
BEGIN
IF ((hctr_int >= 1271) OR (vctr_int >= 480)) THEN
   blank <= '0';
ELSE
   blank <= '1';
END IF;
END PROCESS;
END Behavioral;
