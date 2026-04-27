library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Reg4bits is
    Port (
        clk    : in  STD_LOGIC;
        reset_n  : in  STD_LOGIC;
        Detectcar : in  STD_LOGIC;
        D      : in  STD_LOGIC_VECTOR(3 downto 0);
        Q      : out STD_LOGIC_VECTOR(3 downto 0)
    );
end entity;

architecture Behavioral of Reg4bits is
begin
    process(clk, reset_n)
    begin
        if reset_n = '0' then
            Q <= "0000"; 
        elsif rising_edge(clk) then
            if Detectcar = '1' then
                Q <= D;  
            end if;
        end if;
    end process;
end architecture;
