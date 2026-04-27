library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Decodeur7Seg_tb is
end entity;

architecture Behavioral of Decodeur7Seg_tb is
    -- Signaux pour tester le module 4x
    signal s_entree0, s_entree1, s_entree2, s_entree3 : STD_LOGIC_VECTOR(3 downto 0);
    signal s_HEX0, s_HEX1, s_HEX2, s_HEX3 : STD_LOGIC_VECTOR(6 downto 0);
begin

    -- On teste directement le module regroupant les 4 afficheurs
    UUT: entity work.decodeur7seg_4x
    port map(
        entree0 => s_entree0,
        entree1 => s_entree1,
        entree2 => s_entree2,
        entree3 => s_entree3,
        HEX0    => s_HEX0,
        HEX1    => s_HEX1,
        HEX2    => s_HEX2,
        HEX3    => s_HEX3
    );

    -- Processus de stimuli
    process
    begin
        -- Phase 1 : Test des chiffres de 0 à 9 sur l'afficheur 0
        for i in 0 to 9 loop
            s_entree0 <= std_logic_vector(to_unsigned(i,4));
            s_entree1 <= "0000"; s_entree2 <= "0000"; s_entree3 <= "0000";
            wait for 20 ns;
        end loop;

        -- Phase 2 : Affichage simultané "1234"
        s_entree3 <= "0001"; -- 1
        s_entree2 <= "0010"; -- 2
        s_entree1 <= "0011"; -- 3
        s_entree0 <= "0100"; -- 4
        wait for 100 ns;
        
        -- Phase 3 : Affichage simultané "5678"
        s_entree3 <= "0101"; 
        s_entree2 <= "0110"; 
        s_entree1 <= "0111"; 
        s_entree0 <= "1000";
        wait for 100 ns;

        wait; -- Fin de la simulation
    end process;
end architecture;