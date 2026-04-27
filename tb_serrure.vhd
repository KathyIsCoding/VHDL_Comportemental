library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_Serrure is
end entity;

architecture Behavioral of tb_Serrure is

    signal clk, reset_n, KEY0 : std_logic := '0';
    signal SW : std_logic_vector(3 downto 0) := "0000";
    signal Ouverture : std_logic;
    signal HEX0, HEX1, HEX2, HEX3 : std_logic_vector(6 downto 0);

begin

    UUT : entity work.Serrure
        port map(
            clk       => clk,
            reset_n   => reset_n,
            KEY0      => KEY0,
            SW        => SW,
            Ouverture => Ouverture,
            HEX0      => HEX0,
            HEX1      => HEX1,
            HEX2      => HEX2,
            HEX3      => HEX3
        );

    clk <= not clk after 10 ns;

    process
    begin
        KEY0 <= '0';
        reset_n <= '0';
        wait for 40 ns;

        reset_n <= '1';
        wait for 40 ns;

        -- Code faux : 4 3 2 1
        SW <= "0100"; KEY0 <= '1'; wait for 20 ns; KEY0 <= '0'; wait for 40 ns;
        SW <= "0011"; KEY0 <= '1'; wait for 20 ns; KEY0 <= '0'; wait for 40 ns;
        SW <= "0010"; KEY0 <= '1'; wait for 20 ns; KEY0 <= '0'; wait for 40 ns;
        SW <= "0001"; KEY0 <= '1'; wait for 20 ns; KEY0 <= '0'; wait for 40 ns;

        -- Code correct : 1 2 3 4
        SW <= "0001"; KEY0 <= '1'; wait for 20 ns; KEY0 <= '0'; wait for 40 ns;
        SW <= "0010"; KEY0 <= '1'; wait for 20 ns; KEY0 <= '0'; wait for 40 ns;
        SW <= "0011"; KEY0 <= '1'; wait for 20 ns; KEY0 <= '0'; wait for 40 ns;
        SW <= "0100"; KEY0 <= '1'; wait for 20 ns; KEY0 <= '0'; wait for 40 ns;

        wait;
    end process;

end architecture;
