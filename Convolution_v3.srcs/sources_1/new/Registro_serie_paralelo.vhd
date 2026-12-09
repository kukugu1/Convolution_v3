library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Registro_serie_paralelo is
    generic (
        DATA_WIDTH     : integer   := 32;
        TOTAL_WIDTH    : integer   := 4224;
        reset_polarity : std_logic := '1'
    );
    port (
        clk      : in std_logic;
        rst      : in std_logic;
        enable   : in std_logic;
        load     : in std_logic;
        data_in  : in std_logic_vector(DATA_WIDTH-1 downto 0);
        data_out : out std_logic_vector(TOTAL_WIDTH-1 downto 0)
    );
end entity Registro_serie_paralelo;

architecture Behavioral of Registro_serie_paralelo is
    signal captured_data        : std_logic_vector(DATA_WIDTH-1 downto 0);
    signal Registro_corrimiento : std_logic_vector(TOTAL_WIDTH-1 downto 0);

begin

    CorrimientoDeSalida : process(rst, clk)
    begin
        if rst = reset_polarity then
            Registro_corrimiento <= (others => '0'); 
        elsif rising_edge(clk) then
            if (load = '1') then
                captured_data <= data_in;
                if (enable = '1') then
                    Registro_corrimiento <= Registro_corrimiento(TOTAL_WIDTH-DATA_WIDTH-1 downto 0) & captured_data;
                end if;
            end if;
        end if;
    end process;

    data_out <= Registro_corrimiento;
    
end architecture Behavioral;