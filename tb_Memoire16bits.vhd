library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Memoire16bits_tb is
end entity;

architecture Simulation of Memoire16bits_tb is
    signal clk       : std_logic := '0';
    signal reset_n     : std_logic := '0';
    signal Detectcar : std_logic := '0';
    signal Busint    : std_logic_vector(3 downto 0) := "0000";
    signal Buscode   : std_logic_vector(15 downto 0);

begin
    clk <= not clk after 10 ns;

    UUT : entity work.Memoire16bits
    port map(
        clk       => clk,
        reset_n     => reset_n,
        Detectcar => Detectcar,
        Busint    => Busint,
        Buscode   => Buscode
    );
    process
    begin
        reset_n <= '0';
        wait for 40 ns;
        reset_n <= '1';
        wait for 20 ns;
        -- 1
        Busint <= "0001";
        Detectcar <= '1';
        wait until rising_edge(clk);
        Detectcar <= '0';

        -- 2
        Busint <= "0010";
        wait for 40 ns;
        Detectcar <= '1';
        wait until rising_edge(clk);
        Detectcar <= '0';

        -- 3
        Busint <= "0011";
        wait for 40 ns;
        Detectcar <= '1';
        wait until rising_edge(clk);
        Detectcar <= '0';

        -- 4
        Busint <= "0100";
        wait for 40 ns;
        Detectcar <= '1';
        wait until rising_edge(clk);
        Detectcar <= '0';

        wait;
    end process;

end architecture;
