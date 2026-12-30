library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Normalizer is
port (
	-- input
	sum_exponent : in std_logic_vector(7 downto 0);
	sum_fraction : in std_logic_vector(24 downto 0);
	sum_sign : in std_logic;

	-- output
	normalized_exponent : out std_logic_vector(7 downto 0);
	normalized_fraction : out std_logic_vector(22 downto 0);
	normalized_sign : out std_logic
);
end Normalizer;

architecture Behavioral of Normalizer is
begin
	process(sum_exponent, sum_fraction, sum_sign)

		variable temp_fraction : std_logic_vector(24 downto 0);
		variable temp_exponent : std_logic_vector(7 downto 0);

	begin

		-- ค่าเริ่มต้น
		temp_fraction := sum_fraction;
		temp_exponent := sum_exponent;

		-- กรณีเกิด carry
		if temp_fraction(24) = '1' then
			temp_fraction := std_logic_vector(shift_right(unsigned(temp_fraction), 1));
			temp_exponent := std_logic_vector(unsigned(temp_exponent) + 1);
			normalized_fraction <= temp_fraction(22 downto 0);

		-- กรณีไม่เกิด carry ให้ shift left จนกว่า bit ซ้ายสุดจะเป็น 1
		else
            for i in 1 to 23 loop
        		exit when temp_fraction(23) = '1';
        		temp_fraction := std_logic_vector(shift_left(unsigned(temp_fraction), 1));
        		temp_exponent := std_logic_vector(unsigned(temp_exponent) - 1);
            end loop;
		end if;

		-- ส่งค่าออก
		normalized_fraction <= temp_fraction(22 downto 0);
		normalized_exponent <= temp_exponent;
		normalized_sign <= sum_sign;

	end process;
end Behavioral;
