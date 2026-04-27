library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Detect_tb is
end entity;

architecture Simulation of Detect_tb is
    -- Signaux de test
    signal Clk       : std_logic := '0';
    signal Reset_n   : std_logic := '0';
    signal KEY0      : std_logic := '0';
    signal Detectcar : std_logic;
begin
    -- Instanciation du module à tester
    DUT : entity work.Detect
    port map(
        Clk       => Clk,
        Reset_n   => Reset_n,
        KEY0      => KEY0,
        Detectcar => Detectcar
    );

    -- Génération de l'horloge : période = 20 ns
    Clk <= not Clk after 10 ns;

    -- Stimuli
    process
    begin
        -- Phase 1 : Reset
        Reset_n <= '0';
        KEY0    <= '0';
        wait for 50 ns;

        Reset_n <= '1';
        wait for 40 ns;

        -- Phase 2 : Premier appui (front montant attendu)
        KEY0 <= '1';     -- front montant
        wait for 40 ns;

        -- Phase 3 : On maintient KEY0 = 1 (pas de nouvel impulsion) 
        wait for 60 ns;

        -- Phase 4 : On relâche puis on rappuie
        KEY0 <= '0';
        wait for 40 ns;

        KEY0 <= '1';     -- nouveau front montant → nouvelle impulsion attendue
        wait for 60 ns;

        wait;
    end process;
end architecture;
