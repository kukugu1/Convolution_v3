library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.constantes_pkg.all;

entity Registro_paralelo_serie is
    generic(
        Data_length    : integer   := 128;
        reset_polarity : std_logic := '1';
        Pad_words      : integer   := 2;
        kernel_plus    : integer   := 2;
        Pad_value      : std_logic := '0' 
    );
    Port (
        clk, enable, rst : in std_logic;
        load             : in std_logic;
        Data_in          : in std_logic_vector((Data_length*Data_size)-1 downto 0);
        Data_out         : out std_logic_vector(7 downto 0)
    );
end Registro_paralelo_serie;

architecture Behavioral of Registro_paralelo_serie is
    constant TOTAL_BITS         : integer := (Data_length + 2*Pad_words + kernel_plus) * Data_size;
    constant ZERO_PAD_ini       : std_logic_vector((Pad_words*Data_size)-1 downto 0) := (others => Pad_value);
    constant ZERO_PAD_fin       : std_logic_vector(((Pad_words+kernel_plus)*Data_size)-1 downto 0) := (others => Pad_value);    
    signal Registro_corrimiento : std_logic_vector(TOTAL_BITS-1 downto 0);
    
begin

    CorrimientoDeSalida : process(rst, clk)
    begin
        if rst = reset_polarity then
            Registro_corrimiento <= (others => Pad_value);
        elsif rising_edge(clk) then
            if (load = '1') then
                Registro_corrimiento <= ZERO_PAD_ini & Data_in & ZERO_PAD_fin;
            elsif (enable = '1') then
                Registro_corrimiento <= Registro_corrimiento(TOTAL_BITS-9 downto 0) & "00000000";
            end if;
        end if;
    end process;
    
    Data_out <= Registro_corrimiento(TOTAL_BITS-1 downto TOTAL_BITS-8);

end Behavioral;