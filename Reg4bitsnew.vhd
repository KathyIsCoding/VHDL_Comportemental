library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reg4bitsnew is
    Port ( 
        Detectcar  : in  STD_LOGIC;
        reset_n : in  STD_LOGIC;
        clk   : in  STD_LOGIC;
        D   : in  STD_LOGIC_VECTOR(3 downto 0);
        Q  : out STD_LOGIC_VECTOR(3 downto 0)
    );
end entity;

architecture behavioral of reg4bitsnew is
begin

    -- Instanciation de la bascule pour le bit 0
    bascule_d0 : entity work.basculeD 
        port map (
            clk    => clk,
            reset_n  => reset_n,
            Detectcar => Detectcar,
            D      => D(0),
            Q      => Q(0)
        );

    -- Instanciation de la bascule pour le bit 1
    bascule_d1 : entity work.basculeD 
        port map (
            clk    => clk,
            reset_n  => reset_n,
            Detectcar => Detectcar,
            D      => D(1),
            Q      => Q(1)
        );

    -- Instanciation de la bascule pour le bit 2
    bascule_d2 : entity work.basculeD 
        port map (
            clk    => clk,
            reset_n  => reset_n,
            Detectcar => Detectcar,
            D      => D(2),
            Q      => Q(2)
        );

    -- Instanciation de la bascule pour le bit 3
    bascule_d3 : entity work.basculeD 
        port map (
            clk    => clk,
            reset_n  => reset_n,
            Detectcar => Detectcar,
            D      => D(3),
            Q      => Q(3)
        );

end architecture;