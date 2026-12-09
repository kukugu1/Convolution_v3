library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.constantes_pkg.all;

entity Mask_Adder_tree is
    Port ( 
        Tamano_kernel : in std_logic_vector(1 downto 0); 
        Data_out_3x3  : in Vector_Array(0 to 0)(19 downto 0);
        Data_out_2x2  : in Vector_Array(0 to 0)(19 downto 0);
        Data_out_1x1  : in Vector_Array(0 to 0)(19 downto 0);
        Data_out      : out std_logic_vector(19 downto 0)
    );
end Mask_Adder_tree;

architecture Behavioral of Mask_Adder_tree is
--    Tamaño_kernel <= "11" --kernel 3x3
--    Tamaño_kernel <= "10" --kernel 2x2
--    Tamaño_kernel <= "01" --kernel 1x1
--    Tamaño_kernel <= "00" --kernel XxX (Valor invalido)

begin
    process(Tamano_kernel, Data_out_3x3, Data_out_2x2, Data_out_1x1)
    begin
        case Tamano_kernel is
        -- KERNEL 3x3
            when "11" =>
                Data_out <= Data_out_3x3(0);
                
        -- KERNEL 2x2
            when "10" =>
                Data_out <= Data_out_2x2(0);
                
        -- KERNEL 1x1
            when "01" =>
                Data_out <= Data_out_1x1(0);                            
                                        
            when others =>
                Data_out <= (Others => '0');    
        end case;
    end process;

end Behavioral;
