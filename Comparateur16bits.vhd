library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Comparateur16bits is
    Port (
        Buscode   : in  STD_LOGIC_VECTOR(15 downto 0); -- code saisi
        Ouverture : out STD_LOGIC                       -- ouverture de la serrure
    );
end entity;

architecture Behavioral of Comparateur16bits is
    -- Sorties intermédiaires des 4 comparateurs 4 bits
    signal Comp0, Comp1, Comp2, Comp3 : STD_LOGIC;
begin
    -- Instanciation des 4 comparateurs 4 bits
    Comp4_0: entity work.Comparateur4bits
        port map(
            Datautil => Buscode(3 downto 0),  -- dernier chiffre saisi
            Dataamd  => "0100",               -- 4 en hex = dernier chiffre du code 1234
            CompOK   => Comp0
        );

    Comp4_1: entity work.Comparateur4bits
        port map(
            Datautil => Buscode(7 downto 4),  -- deuxième chiffre
            Dataamd  => "0011",               -- 3
            CompOK   => Comp1
        );

    Comp4_2: entity work.Comparateur4bits
        port map(
            Datautil => Buscode(11 downto 8), -- troisième chiffre
            Dataamd  => "0010",               -- 2
            CompOK   => Comp2
        );

    Comp4_3: entity work.Comparateur4bits
        port map(
            Datautil => Buscode(15 downto 12), -- premier chiffre
            Dataamd  => "0001",                -- 1
            CompOK   => Comp3
        );

    -- Concaténation des sorties de chacun des comparateurs
    Ouverture <= Comp0 and Comp1 and Comp2 and Comp3;

end architecture;
