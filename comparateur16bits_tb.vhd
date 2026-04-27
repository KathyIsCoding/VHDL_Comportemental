library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Comparateur16bits_tb is
end entity;

architecture Behavioral of Comparateur16bits_tb is

    signal Buscode   : STD_LOGIC_VECTOR(15 downto 0);
    signal Ouverture : STD_LOGIC;

begin

    UUT : entity work.Comparateur16bits
    port map(
        Buscode   => Buscode,
        Ouverture => Ouverture
    );

    process
    begin
        -- Code totalement faux
        Buscode <= "0000" & "0000" & "0000" & "0000";
        wait for 20 ns;

        -- Un seul chiffre faux càd 1235
        Buscode <= "0001" & "0010" & "0011" & "0101";
        wait for 20 ns;

        -- Mauvais premier chiffre càd 2234
        Buscode <= "0010" & "0010" & "0011" & "0100";
        wait for 20 ns;

        -- Code correct càd 1234
        Buscode <= "0001" & "0010" & "0011" & "0100";
        wait for 20 ns;

        wait;
    end process;

end architecture;
