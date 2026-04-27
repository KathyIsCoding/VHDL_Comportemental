library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity basculeD is
    Port (
        clk    : in  STD_LOGIC;  -- horloge
        reset_n  : in  STD_LOGIC;  -- reset asynchrone actif bas
        Detectcar : in  STD_LOGIC;  -- activation
        D      : in  STD_LOGIC;  -- entrée 
        Q      : out STD_LOGIC   -- sortie
    );
end entity;

architecture Behavioral of basculeD is
begin
    process(clk, reset_n)
        begin
            if reset_n = '0' then 
                Q <= '0';  
            elsif rising_edge(clk) 
            then
                if Detectcar = '1' then Q <= D; 
                end if;
            end if;
    end process;
end architecture;
