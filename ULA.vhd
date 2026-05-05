






library ieee;
use ieee.std_logic_1164.all;


entity ula is
    port(
        a, b : in std_logic_vector (3 downto 0);  ------- entradas a3, a2, a1, a0 e b3, b2, b1, b0
        sel  : in std_logic_vector (2 downto 0);  ------- seletor sel2, sel1, sel0
        s    : out std_logic_vector (3 downto 0); ------- saídas s2, s1, s0
        fz   : out std_logic;                     ------- flag zero
        fn   : out std_logic;                     ------- flag negativo
        fco  : out std_logic;                     ------- flag carry out
        fof  : out std_logic                      ------- flag overflow

    );
end ula;

architecture logica of ula is
begin
    with sel select
        s <= a when "000", ----- colocar operação de soma
             b when "001", ----- colocar operação de subtração
             a when "010",
             b when "011",
             a or b when "100",
             a and b when "101",
             a xor b when "110",
             not a when "111",
             (others => '0') when others;


end logica;