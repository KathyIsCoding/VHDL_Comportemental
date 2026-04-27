library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Memoire16bits is
    Port ( 
        clk       : in  STD_LOGIC;
        reset_n     : in  STD_LOGIC;  -- front de validation
        Detectcar : in  STD_LOGIC;  -- Signal de validation (consigne)
        Busint    : in  STD_LOGIC_VECTOR(3 downto 0);  -- nouveau chiffre
        Buscode   : out STD_LOGIC_VECTOR(15 downto 0) -- mémoire 16 bits
    );
end entity;

architecture Behavioral of Memoire16bits is
    -- Signaux internes pour le décalage entre les registres
    signal R1, R2, R3, R4 : std_logic_vector(3 downto 0);
begin 

    -- REGISTRE 1 : Reçoit le dernier chiffre saisi (Busint)
    -- Poids faible du Buscode
    reg1 : entity work.reg4bitsnew port map (
        clk   => clk,
        reset_n => reset_n,
        Detectcar  => Detectcar, -- Utilisation du signal Detectcar
        D   => Busint,
        Q  => R1
    );

    -- REGISTRE 2 : Reçoit l'ancienne valeur du premier
    reg2 : entity work.reg4bitsnew port map (
        clk   => clk,
        reset_n => reset_n,
        Detectcar  => Detectcar,
        D   => R1,
        Q  => R2
    );

    -- REGISTRE 3 : Reçoit l'ancienne valeur du second
    reg3 : entity work.reg4bitsnew port map (
        clk   => clk,
        reset_n => reset_n,
        Detectcar  => Detectcar,
        D   => R2,
        Q  => R3
    );

    -- REGISTRE 4 : Reçoit l'ancienne valeur du troisième
    -- Poids fort du Buscode (premier chiffre tapé)
    reg4 : entity work.reg4bitsnew port map (
        clk   => clk,
        reset_n => reset_n,
        Detectcar  => Detectcar,
        D   => R3,
        Q  => R4
    );

    -- Concaténation selon la consigne :
    -- R4 (1er tapé) & R3 & R2 & R1 (dernier tapé)
    Buscode <= R4 & R3 & R2 & R1;

end architecture;