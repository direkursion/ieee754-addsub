library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity SignificandAddSub is
port (
	-- input
	-- เครื่องหมาย
	a_sign : in std_logic;
	b_sign : in std_logic;

	-- เศษส่วนหลัง shift
	shifted_a_fraction : in std_logic_vector(24 downto 0);
	shifted_b_fraction : in std_logic_vector(24 downto 0);

	-- เลือกการบวกหรือลบ
	add_sub : in std_logic;

	-- output
	sum_fraction : out std_logic_vector(24 downto 0);
	sum_sign : out std_logic
);
end SignificandAddSub;

architecture Behavioral of SignificandAddSub is
begin
	process(a_sign, b_sign, shifted_a_fraction, shifted_b_fraction, add_sub)

		variable temp_b_sign : std_logic;

	begin

		-- เลือกการบวกหรือลบ
		if add_sub = '1' then
			temp_b_sign := b_sign;
		else
			temp_b_sign := not b_sign;
		end if;

		-- กรณีเครื่องหมายเดียวกัน
		if (a_sign xor temp_b_sign) = '0' then

			sum_fraction <= std_logic_vector(unsigned(shifted_a_fraction) + unsigned(shifted_b_fraction));
			sum_sign <= a_sign;

		-- กรณีคนละเครื่องหมาย
		else
			-- A มากกว่า B
			if unsigned(shifted_a_fraction) > unsigned(shifted_b_fraction) then
				sum_fraction <= std_logic_vector(unsigned(shifted_a_fraction) - unsigned(shifted_b_fraction));
				sum_sign <= a_sign;

			-- B มากกว่า A
			elsif unsigned(shifted_b_fraction) > unsigned(shifted_a_fraction) then
				sum_fraction <= std_logic_vector(unsigned(shifted_b_fraction) - unsigned(shifted_a_fraction));
				sum_sign <= temp_b_sign;

			-- A เท่ากับ B
			else
				sum_fraction <= "0000000000000000000000000";
				sum_sign <= '0';
			end if;

		end if;

	end process;
end Behavioral;
