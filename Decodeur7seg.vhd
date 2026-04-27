library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Decodeur7Seg is
    Port(
        BCD : in STD_LOGIC_VECTOR(3 downto 0); --entrée
        HEX : out STD_LOGIC_VECTOR(6 downto 0) --sortie
    );
end entity;

architecture Behavioral of Decodeur7Seg is
begin
    process(BCD)
    begin
        case BCD is
            when "0000" => HEX <= "1111110"; -- 0
            when "0001" => HEX <= "0110000"; -- 1
            when "0010" => HEX <= "1101101"; -- 2
            when "0011" => HEX <= "1111001"; -- 3
            when "0100" => HEX <= "0110011"; -- 4
            when "0101" => HEX <= "1011011"; -- 5
            when "0110" => HEX <= "1011111"; -- 6
            when "0111" => HEX <= "1110000"; -- 7
            when "1000" => HEX <= "1111111"; -- 8
            when "1001" => HEX <= "1111011"; -- 9
            when others => HEX <= "0000000"; -- par défaut
        end case;
    end process;
end architecture;


