library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.constantes_pkg.all;

entity AT_E5 is
    Port (
        clk  : in std_logic;
        k1x1 : in std_logic_vector(15 downto 0);        
        s3   : in  Vector_Array(0 to 0)(18 downto 0);
        s4   : out Vector_Array(0 to 0)(19 downto 0)
    );
end AT_E5;

architecture Behavioral of AT_E5 is
    
begin
    process(clk)
    begin
        if rising_edge(clk) then
            s4(0) <= std_logic_vector(
                resize(signed(s3(0)), 20) + resize(signed(k1x1), 20)
            );
        end if;
    end process;

end Behavioral;
