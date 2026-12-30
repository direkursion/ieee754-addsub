library ieee;
use ieee.std_logic_1164.all;

entity ResultPacker is
port (
    -- input
    sign : in std_logic;
    exponent : in std_logic_vector(7 downto 0);
    fraction : in std_logic_vector(22 downto 0);

    -- output
    result : out std_logic_vector(31 downto 0)
);
end ResultPacker;

architecture Dataflow of ResultPacker is
begin
    -- เอามารวมกัน
    result <= sign & exponent & fraction;
end Dataflow;
