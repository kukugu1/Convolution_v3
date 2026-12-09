library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.constantes_pkg.all;

entity AT_E4 is
    Port (
        clk : in std_logic;
        s2  : in  Vector_Array(0 to 1)(17 downto 0);
        s3  : out Vector_Array(0 to 0)(18 downto 0)
    );
end AT_E4;

architecture Behavioral of AT_E4 is
    
begin
    process(clk)
    begin
        if rising_edge(clk) then
            s3(0) <= std_logic_vector(
                resize(signed(s2(0)), 19) + resize(signed(s2(1)), 19)
            );
        end if;
    end process;

end Behavioral;
