LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;
ENTITY generador_hsync IS
PORT ( h_cuenta : in std_logic_vector (10 downto 0);
             clk50MHz : in std_logic;
             reset : in std_logic;
             hsync : out std_logic);
END generador_hsync;

ARCHITECTURE comportamiento OF generador_hsync IS
SIGNAL h_cuenta_int : integer range 0 to 1588;
SIGNAL hsync_aux, change_h: std_logic;  -- Creamos dos señales auxiliares
BEGIN
h_cuenta_int <= CONV_INTEGER (h_cuenta); -- Conversión de tipo para trabajar internamente con números enteros
hsync <= hsync_aux;  -- Asignación de la salida, trabajamos con una señal de salida auxiliar por medio de un biestable de
                                    -- generación de hsync, que se inicializa a nivel uno

PROCESS (clk50MHz,reset,change_h)
BEGIN
IF reset = '1' THEN
  hsync_aux <= '1';
ELSIF clk50MHz='1' AND clk50MHz'event THEN
  IF change_h = '1' THEN
      hsync_aux <= not hsync_aux;
  ELSE
      hsync_aux <= hsync_aux; -- Esta asignación no es estrictamente necesaria, pero la mostramos para que quede más claro
  END IF;
END IF;
END PROCESS;

PROCESS (h_cuenta_int) -- Proceso que genera los instantes en los que hsync cambia de valor
BEGIN
-- La señal hsync debe cambiar de estado en los instantes 26.06ms y 29.87 ms. Para ello, la señal change_h debe activarse en esos instantes, y sólo en esos
IF (h_cuenta_int = 1303) OR (h_cuenta_int = 1494) THEN
   change_h <= '1';
ELSE
   change_h <= '0';
END IF;
END PROCESS;
END comportamiento;
