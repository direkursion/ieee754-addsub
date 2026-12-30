library ieee;
use ieee.std_logic_1164.all;

entity OperandUnpacker is
port (
    -- Input
    -- อินพุต 32 bit
    value : in std_logic_vector(31 downto 0);
    
    -- Output
    -- เครื่องหมายขนาด 1 บิต
    sign : out std_logic;
    -- เลขชี้กำลังขนาด 8 bit
    exponent : out std_logic_vector(7 downto 0);
    -- เศษส่วนขนาด 23 bit
    fraction : out std_logic_vector(22 downto 0)
);
end OperandUnpacker;

architecture Dataflow of OperandUnpacker is
begin
    -- แยกแต่ละส่วน
    -- bit หน้าสุดเป็นเครื่องหมาย
    sign <= value(31);
    
    -- เลขชี้กำลัง
    exponent <= value(30 downto 23);
    
    -- เศษส่วน
    fraction <= value(22 downto 0);
end Dataflow;