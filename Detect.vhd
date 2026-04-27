library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Detect is
    Port (
        Clk       : in  STD_LOGIC;  -- horloge du système
        Reset_n   : in  STD_LOGIC;  -- reset actif bas
        KEY0      : in  STD_LOGIC;  -- bouton de validation
        Detectcar : out STD_LOGIC   -- impulsion d'1 cycle d'horloge
    );
end entity;

architecture Behavioral of Detect is
    signal last_KEY0 : STD_LOGIC := '0';  -- registre pour mémoriser l'état précédent de KEY0
begin
    process(Clk, Reset_n)
    begin
        if Reset_n = '0' then
            Detectcar <= '0';
        elsif rising_edge(Clk) then
            -- Impulsion sur front montant
            Detectcar <= '0';  -- valeur par défaut
            if (KEY0 = '1' and last_KEY0 = '0') then
                Detectcar <= '1';  -- front montant détecté
            end if;
            -- mémorisation de l'état précédent
            last_KEY0 <= KEY0;
        end if;
    end process;
end architecture;
