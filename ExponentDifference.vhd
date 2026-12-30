library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ExponentDifference is
port (
	-- input
	-- เลขชี้กำลัง
	a_exponent : in std_logic_vector(7 downto 0);
	b_exponent : in std_logic_vector(7 downto 0);

	-- เศษส่วน
	a_fraction : in std_logic_vector(22 downto 0);
	b_fraction : in std_logic_vector(22 downto 0);

	-- output
	exponent_diff : out std_logic_vector(7 downto 0);
	sum_exponent : out std_logic_vector(7 downto 0);
	shifted_a_fraction : out std_logic_vector(24 downto 0);
	shifted_b_fraction : out std_logic_vector(24 downto 0)
);
end ExponentDifference;

architecture Behavioral of ExponentDifference is
begin
	process(a_exponent, b_exponent, a_fraction, b_fraction)

		variable diff : unsigned(7 downto 0);
		variable temp_a_fraction : std_logic_vector(24 downto 0);
		variable temp_b_fraction : std_logic_vector(24 downto 0);

	begin

		-- กำหนดค่าเริ่มต้น
		diff := "00000000";

		-- เติม carry และ hidden bit
		temp_a_fraction := "01" & a_fraction;
		temp_b_fraction := "01" & b_fraction;

		-- กรณีเลขชี้กำลัง A มากกว่า B
		if unsigned(a_exponent) > unsigned(b_exponent) then
			sum_exponent <= a_exponent;
			diff := unsigned(a_exponent) - unsigned(b_exponent);

			-- ห่างเกิน 23 ให้ B เป็นศูนย์
			if diff > "00010111" then
				temp_b_fraction := "0000000000000000000000000";

			-- ห่างไม่เกิน 23 shift right b ตามจำนวน diff
			else
				temp_b_fraction := std_logic_vector(shift_right(unsigned(temp_b_fraction), to_integer(diff)));
			end if;

		else
			-- กรณีเลขชี้กำลัง A เท่ากับ B ไม่ต้อง shift
			if unsigned(a_exponent) = unsigned(b_exponent) then
				sum_exponent <= a_exponent;
				diff := "00000000";

			-- กรณีเลขชี้กำลัง B มากกว่า A
			else
				sum_exponent <= b_exponent;
				diff := unsigned(b_exponent) - unsigned(a_exponent);

				-- ห่างเกิน 23 ให้ A เป็นศูนย์
				if diff > "00010111" then
					temp_a_fraction := "0000000000000000000000000";

				-- ห่างไม่เกิน 23 shift right a ตามจำนวน diff
				else
					temp_a_fraction := std_logic_vector(shift_right(unsigned(temp_a_fraction), to_integer(diff)));
				end if;

			end if;

		end if;

		-- ส่งค่าออก
		exponent_diff <= std_logic_vector(diff);
		shifted_a_fraction <= temp_a_fraction;
		shifted_b_fraction <= temp_b_fraction;

	end process;
end Behavioral;
