library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.constantes_pkg.all;

entity Adder_tree is
    generic(
        NUM_REGS : integer := 9
    );
    Port (
        clk, load      : in std_logic;
        Data_in_kernel : in Data_array(0 to NUM_REGS-1);
        Data_in_matriz : in Data_array(0 to NUM_REGS-1);
        Data_out_3x3   : out Vector_Array(0 to 0)(19 downto 0);
        Data_out_2x2   : out Vector_Array(0 to 0)(19 downto 0);
        Data_out_1x1   : out Vector_Array(0 to 0)(19 downto 0)
    );
end Adder_tree;

architecture Behavioral of Adder_tree is
    signal Registros_kernel, Registros_matriz : Data_array(0 to NUM_REGS-1);

    signal P  : Vector_Array(0 to NUM_REGS-1)(15 downto 0);
    signal s1 : Vector_Array(0 to 3)(16 downto 0);
    signal s2 : Vector_Array(0 to 1)(17 downto 0);
    signal s3 : Vector_Array(0 to 0)(18 downto 0);
    signal s4 : Vector_Array(0 to 0)(19 downto 0);
    
    -- Registros de corrimiento
    signal k1x1 : Matrix_Array(0 to 1, 0 to 3)(15 downto 0); -- Matrix_Array(cantidad de datos a recorrer, cantidad máxima de corrimiento de dato)
    signal k2x2 : Vector_Array(0 to 1)(17 downto 0); -- 2 ciclos de corrimiento de dato de 18 bits.
    
begin
    
    Registros : entity work.AT_Registros
    generic map(
        NUM_REGS => NUM_REGS
    )
    port map(
        clk              => clk,
        load             => load,
        Data_in_kernel   => Data_in_kernel,
        Data_in_matriz   => Data_in_matriz,
        Registros_kernel => Registros_kernel,
        Registros_matriz => Registros_matriz
    );
    
    E1 : entity work.AT_E1
    generic map(
        NUM_REGS => NUM_REGS
    )
    port map(
        clk              => clk,
        Registros_kernel => Registros_kernel,
        Registros_matriz => Registros_matriz,
        P                => P
    );
    
    E2 : entity work.AT_E2
    generic map(
        NUM_REGS => NUM_REGS
    )
    port map(
        clk  => clk,
        P    => P,
        s1   => s1
    );
    
    E3 : entity work.AT_E3
    port map(
        clk  => clk,
        s1   => s1,
        s2   => s2
    );
    
    E4 : entity work.AT_E4
    port map(
        clk  => clk,
        s2   => s2,
        s3   => s3
    );
    
    E5 : entity work.AT_E5
    port map(
        clk  => clk,
        k1x1 => k1x1(1,2),
        s3   => s3,
        s4   => s4
    );
         
    process(clk)
    begin
        if rising_edge(clk) then
        -- Etapa 2 Suma        
            k1x1(0,0) <= P(8);
            k1x1(1,0) <= P(0);
            
        -- Etapa 3 Suma        
            k1x1(0,1) <= k1x1(0,0);
            k1x1(1,1) <= k1x1(1,0);

        -- Etapa 4 Suma 
            k1x1(0,2) <= k1x1(0,1);
            k1x1(1,2) <= k1x1(1,1);
            k2x2(0)   <= s2(0);
            
        -- Etapa 5 Suma 
            k1x1(0,3) <= k1x1(0,2);
            k2x2(1)   <= k2x2(0);
            
        end if;
    end process;
    
    Data_out_3x3 <= s4;
    Data_out_2x2(0) <= std_logic_vector(resize(signed(k2x2(1)),20));
    Data_out_1x1(0) <= std_logic_vector(resize(signed(k1x1(0,3)),20));

end Behavioral;