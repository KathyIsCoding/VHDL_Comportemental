library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decodeur7seg_4x is
    Port (
        entree0: in STD_LOGIC_VECTOR(3 downto 0);
        entree1: in STD_LOGIC_VECTOR(3 downto 0);
        entree2: in STD_LOGIC_VECTOR(3 downto 0);
        entree3: in STD_LOGIC_VECTOR(3 downto 0);
        HEX0 : out STD_LOGIC_VECTOR(6 downto 0) := "0000000";
        HEX1 : out STD_LOGIC_VECTOR(6 downto 0) := "0000000";
        HEX2 : out STD_LOGIC_VECTOR(6 downto 0) := "0000000";
        HEX3 : out STD_LOGIC_VECTOR(6 downto 0) := "0000000");
end entity;

architecture behavioral of decodeur7seg_4x is
begin
    afficheur_0 : entity work.decodeur7seg
    port map (
        BCD => entree0,
        HEX => HEX0);

    afficheur_1: entity work.decodeur7seg
    port map(
        BCD => entree1,
        HEX => HEX1);

    afficheur_2 : entity work.decodeur7seg
    port map (
        BCD => entree2,
        HEX => HEX2);

    afficheur_3 : entity work.decodeur7seg
    port map (
        BCD => entree3,
        HEX => HEX3);

end architecture;