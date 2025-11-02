library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity bs_controller is

	Port(clk,rstn		: IN	STD_LOGIC;
		  in_sample		: IN	SIGNED(15 downto 0);
		  sample_en		: IN	STD_LOGIC;
		  bs_en			: OUT STD_LOGIC
		  );		

end entity;


architecture rtl of bs_controller is

	signal permanent_bs 	: STD_LOGIC := '0';
	signal sample_reg 	: SIGNED(15 downto 0);
	signal cnt 				: unsigned(14 downto 0);
	signal acc 				: unsigned(45 downto 0);
	signal old_bs_en 		: STD_LOGIC;

begin

	sample_reg <= in_sample;

	process(clk, rstn) 
	
		VARIABLE  pow : unsigned(31 downto 0);
		
	begin
	
		if rstn = '0' then
			old_bs_en <= '0';
			acc <= (others => '0');
			cnt <= (others => '0');
			
		elsif rising_edge(clk) then
			old_bs_en <= '0';
			
			if sample_en = '1' then
				cnt <= cnt + 1;
				
				if cnt < 32767 then
					acc <= acc + unsigned(abs(sample_reg));
					
				elsif old_bs_en = '0' then
					pow := resize(acc/32768, 32);
					acc <= (others => '0');
					cnt <= (others => '0');
					
					if (pow > 700) then --692
						old_bs_en <= '1';
					end if;
					
				else
					acc <= (others => '0');
					cnt <= (others => '0');
					
				end if;
			end if;
		end if;
		
	end process;
	
	bs_en <= old_bs_en; 

end architecture;