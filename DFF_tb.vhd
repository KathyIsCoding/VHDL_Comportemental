library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DFF_tb is
end entity;

architecture simulation of DFF_tb is

    signal clk    : std_logic := '0';
    signal reset_n  : std_logic := '0';
    signal Detectcar : std_logic := '0';
    signal D      : std_logic := '0';
    signal Q      : std_logic;

begin
    -- Instanciation de la bascule
    DUT : entity work.basculeD
    port map(
        clk    => clk,
        reset_n  => reset_n,
        Detectcar => Detectcar,
        D      => D,
        Q      => Q
    );

    -- Génération horloge : période = 20 ns
    clk <= not clk after 10 ns;

    -- Stimuli
    process
    begin
        -- Phase 1 : Reset
        reset_n  <= '0';
        Detectcar <= '0';
        D      <= '0';
        wait for 40 ns;
        reset_n <= '1';
        wait for 40 ns;
        -- Phase 2 : Detectcar = 1 → Q doit suivre D sur front montant
        Detectcar <= '1';
        D <= '1';
        wait for 40 ns;   -- un front d'horloge passe → Q = 1
        D <= '0';
        wait for 40 ns;   -- front suivant → Q = 0
        -- Phase 3 : Detectcar = 0 → Q doit rester inchangé
        Detectcar <= '0';
        D <= '1';
        wait for 80 ns;   -- Q doit rester stable
        -- Phase 4 : nouveau reset
        reset_n <= '0';
        wait for 30 ns;
        reset_n <= '1';
        wait for 40 ns;
        wait;
    end process;
end architecture;
