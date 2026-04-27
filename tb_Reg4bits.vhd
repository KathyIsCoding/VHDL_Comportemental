library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Reg4bits_tb is
end entity;

architecture archi of Reg4bits_tb is
    signal clk : std_logic := '0';
    signal reset_n : std_logic := '0';
    signal Detectcar : std_logic := '0';
    signal D : std_logic_vector(3 downto 0) := (others => '0');
    signal Q : std_logic_vector(3 downto 0);
begin

    UUT : entity work.Reg4bitsnew
    port map(
        clk    => clk,
        reset_n  => reset_n,
        Detectcar => Detectcar,
        D => D,
        Q => Q
    );

    -- Horloge : période 20 ns
    clk <= not clk after 10 ns;

    process
    begin
        -- Phase 1 : Reset
        reset_n <= '0';
        Detectcar <= '0';
        D <= "0000";
        wait for 40 ns;

        reset_n <= '1';
        wait for 40 ns;
        -- Phase 2 : Detectcar = 1 → Q doit charger D
        Detectcar <= '1';
        D <= "1010";
        wait for 40 ns;     -- Front montant → Q = 1010

        D <= "0101";
        wait for 40 ns;     -- Front suivant → Q = 0101

        -- Phase 3 : Detectcar = 0 → Q doit rester inchangé
        Detectcar <= '0';
        D <= "1111";
        wait for 80 ns;     -- Q doit rester = 0101
        -- Phase 4 : nouveau reset
        reset_n <= '0';
        wait for 30 ns;

        reset_n <= '1';
        wait for 40 ns;

        wait;
    end process;

end architecture;
