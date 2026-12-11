library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.constantes_pkg.all;

entity Test_Control_Bus_In is
    Port(
        Data_in  : in std_logic_vector((matriz_size*Data_size)-1 downto 0); --1024 datos para 128 registros de 8 bits
        clk, reset, selector, AW_A  : in std_logic;
        Bus_valid_Size              : in std_logic_vector(2 downto 0);
        kernel, Padding             : in std_logic_vector(1 downto 0);
        rst_RPS_0, CAP_RPS_0, SEL_0 : out std_logic;
        CW_A                        : out std_logic;
        Data_out_k                  : out Data_array(0 to (Max_kernel_size*Max_kernel_size)-1);
        Data_out_m                  : out Data_array(0 to (Max_kernel_size*Max_kernel_size)-1)
    );
end Test_Control_Bus_In;

architecture Behavioral of Test_Control_Bus_In is
signal EN_1, EN_1M, EN_1K, rst_VD : std_logic;
signal rst_RPS, CAP_RPS, SEL      : std_logic;
signal rst_RPS_Full               : std_logic;
signal Data_out_RPS               : std_logic_vector(Data_size-1 downto 0) := x"00";
signal kernel_in, matriz_in       : std_logic_vector(Data_size-1 downto 0) := x"00";

begin
    rst_RPS_Full <= rst_RPS OR reset;
    rst_RPS_0 <= rst_RPS;
    CAP_RPS_0 <= CAP_RPS;
    SEL_0     <= SEL;
    EN_1      <= EN_1M OR EN_1K;
    
    CBI : entity work.Control_Bus_in
    generic map(
        Register_kernel_size => Max_kernel_size*Max_kernel_size,
        reset_polarity       => reset_polarity,
        matriz_size          => matriz_size,
        kernel_plus          => kernel_plus_c
    )
    port map(
        clk            => clk,
        selector       => selector,
        rst            => reset,
        AW_A           => AW_A,
        Not_WAIT       => '1',
        Bus_valid_Size => Bus_valid_Size,
        kernel         => kernel,
        Padding        => Padding,
        rst_RPS        => rst_RPS,
        rst_VD         => rst_VD,
        CAP            => CAP_RPS,
        EN_1K          => EN_1K,
        EN_1M          => EN_1M,
        SEL            => SEL,
        CW_A           => CW_A
    );
    
    Parallel_Serial_Register : entity work.Registro_paralelo_serie
    generic map(
        Data_length    => matriz_size,
        reset_polarity => reset_polarity,
        Pad_words      => Max_padd_size,
        kernel_plus    => kernel_plus_c,
        Pad_value      => Pad_value
    )
    port map(
        clk            => clk,
        enable         => EN_1,
        load           => CAP_RPS,
        rst            => rst_RPS_Full,
        Data_in        => Data_in,
        Data_out       => Data_out_RPS
    );
    
    Demux1 : entity work.Demux
    generic map(
        Data_length => 8
    )
    port map(
        sel      => SEL,
        entrada  => Data_out_RPS,
        salida_1 => matriz_in,
        salida_0 => kernel_in
    );

    Kernel_Registers : entity work.Registros_kernel
    generic map(
        Data_length    => Data_size,
        reset_polarity => reset_polarity,
        NUM_REGS       => Max_kernel_size*Max_kernel_size
    )    
    port map(
        clk            => clk,    
        rst            => reset,
        enable         => EN_1K,
        Data_in        => kernel_in,
        Data_out       => Data_out_k
    );
    
    Matrix_Registers : entity work.Registros_Matriz
    generic map(
        Data_length    => Data_size,
        reset_polarity => reset_polarity,
        Matriz_size    => matriz_size+2*Max_padd_size,
        KERNEL_SIZE    => Max_kernel_size,
        kernel_plus    => kernel_plus_c
    )
    port map(
        clk      => clk,
        rst      => reset,
        enable   => EN_1M,
        Data_in  => matriz_in,
        Data_out => Data_out_m
    );

end Behavioral;
