library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Serrure is
    Port(
        clk       : in  STD_LOGIC;
        reset_n   : in  STD_LOGIC;
        KEY0      : in  STD_LOGIC;
        SW        : in  STD_LOGIC_VECTOR(3 downto 0);
        Ouverture : out STD_LOGIC;
        HEX0, HEX1, HEX2, HEX3 : out STD_LOGIC_VECTOR(6 downto 0)
    );
end entity;

architecture Structural of Serrure is
    signal Detectcar : STD_LOGIC;
    signal Buscode   : STD_LOGIC_VECTOR(15 downto 0);
begin

    DET : entity work.Detect
        port map(
            clk       => clk,
            reset_n   => reset_n,
            KEY0      => KEY0,
            Detectcar => Detectcar
        );

    MEM : entity work.Memoire16bits
        port map(
            clk       => clk,
            reset_n   => reset_n,
            Detectcar => Detectcar,
            Busint    => SW,
            Buscode   => Buscode
        );

    COMP16 : entity work.Comparateur16bits
        port map(
            Buscode   => Buscode,
            Ouverture => Ouverture
        );

    AFF : entity work.decodeur7seg_4x
        port map(
            entree0 => Buscode(3 downto 0),
            entree1 => Buscode(7 downto 4),
            entree2 => Buscode(11 downto 8),
            entree3 => Buscode(15 downto 12),
            HEX0    => HEX0,
            HEX1    => HEX1,
            HEX2    => HEX2,
            HEX3    => HEX3
        );

end architecture;

