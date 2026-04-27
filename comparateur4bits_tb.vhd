library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Comparateur4bits_tb is
end entity;

architecture Behavioral of Comparateur4bits_tb is

    signal Datautil : STD_LOGIC_VECTOR(3 downto 0);
    signal Dataamd  : STD_LOGIC_VECTOR(3 downto 0);
    signal CompOK   : STD_LOGIC;

begin
    -- Instanciation du comparateur
    UUT : entity work.Comparateur4bits
    port map(
        Datautil => Datautil,
        Dataamd  => Dataamd,
        CompOK   => CompOK
    );

    process
    begin
        -- Code secret
        Dataamd <= "0101";  --Code secret = 5
        
        -- Tentative 1 avec un code totalement faux
        Datautil <= "0000";
        wait for 20 ns;

        -- Tentative 2 avec un code proche mais encore faux
        Datautil <= "0100";
        wait for 20 ns;

        -- Tentative 3 avec le BON CODE
        Datautil <= "0101";
        wait for 20 ns;

        -- Tentative 4 code redevenu faux
        Datautil <= "0110";
        wait for 20 ns;

        wait;
    end process;

end architecture;
