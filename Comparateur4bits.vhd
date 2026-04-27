library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Comparateur4bits is
    Port (
        Datautil : in  STD_LOGIC_VECTOR(3 downto 0); -- code saisi par l'utilisateur
        Dataamd  : in  STD_LOGIC_VECTOR(3 downto 0); -- code attendu (secret)
        CompOK   : out STD_LOGIC                     -- égalité détectée
    );
end entity;

architecture Behavioral of Comparateur4bits is
begin
    CompOK <= '1' when  Datautil = Dataamd else '0';
end architecture;
