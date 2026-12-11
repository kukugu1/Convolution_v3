library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

package constantes_pkg is
    constant matriz_size        : integer := 128;
    constant Data_out_size      : integer := 32;
    constant Data_size          : integer := 8;
    constant bias_size          : integer := 8;
    constant Max_kernel_size    : integer := 3;
    constant Max_padd_size      : integer := 2;
    constant kernel_plus_c      : integer := 2;
    constant Max_size_AT_output : integer := 20;
    constant reset_polarity     : std_logic := '1';
    constant pad_value          : std_logic := '0';
    constant zeros              : std_logic_vector(Data_size-1 downto 0) := (others => '0');
    constant num_etapas_en_el_AT: integer := 5; 

    type Data_array   is array (natural range <>) of std_logic_vector(7 downto 0);
    type Data_matriz  is array (natural range <>) of Data_array;

    type indice_array is array (natural range <>) of natural;
    type Vector_Array is array (natural range <>) of std_logic_vector;
    type Matrix_Array is array (natural range <>, natural range <>) of std_logic_vector;

    -- Etapa 1: pares dentro de P (9 elementos, 16 bits c/u) -> s1 (4 elem, 17 bits)
    constant PAR_ALTO_1 : indice_array(0 to 3) := (8,6,4,2); -- sobra el 0
    constant PAR_BAJO_1 : indice_array(0 to 3) := (7,5,3,1);

    -- Etapa 2: pares dentro de s1 -> s2 (2 elem, 18 bits)
    constant PAR_ALTO_2 : indice_array(0 to 1) := (0,2);
    constant PAR_BAJO_2 : indice_array(0 to 1) := (1,3);

end package;
