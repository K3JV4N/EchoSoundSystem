library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

entity volume_modifier is

	Port(clk,rstn     : IN 	STD_LOGIC;
		  in_sample    : IN	SIGNED(15 downto 0);
		  volume			: IN	UNSIGNED(3 downto 0);
		  ADC_en 		: IN 	STD_LOGIC;
		  mod_sample 	: OUT SIGNED(15 downto 0);
		  balance_en 	: OUT	STD_LOGIC
		  );
		 
end entity;


architecture rtl of volume_modifier is

	SIGNAL tmp_mod_sample 	: SIGNED(15 downto 0);
	SIGNAL sf 					: SIGNED(17 downto 0);
	SIGNAL old_adc_en			: STD_LOGIC;
	SIGNAL pipelined_sample	: SIGNED(15 downto 0);
		
begin

	process(clk, rstn) 
	
		VARIABLE tmp : SIGNED(17 downto 0) := (others => '0');
		
	begin
	
		if (rstn = '0') then
			
		elsif rising_edge(clk) then
			old_adc_en <= ADC_en;
			
			if old_adc_en = '1' then
				tmp_mod_sample <= pipelined_sample;
			end if;
			
			tmp := resize(shift_right(sf*in_sample, 16),18);
			pipelined_sample <= resize(tmp,16);
		end if;
		
	end process;


	balance_en <='1' when old_adc_en = '1' else '0';

	sf <= to_signed(65536, 18) when volume = "1111" else
			to_signed(49152, 18) when volume = "1110" else
			to_signed(36864, 18) when volume = "1101" else
			to_signed(27648, 18) when volume = "1100" else
			to_signed(20736, 18) when volume = "1011" else
			to_signed(15552, 18) when volume = "1010" else
			to_signed(11664, 18) when volume = "1001" else
			to_signed(8748, 18)  when volume = "1000" else
			to_signed(6561, 18) 	when volume = "0111" else
			to_signed(4921, 18)	when volume = "0110" else
			to_signed(3691, 18) 	when volume = "0101" else
			to_signed(2768, 18) 	when volume = "0100" else
			to_signed(2076, 18) 	when volume = "0011" else
			to_signed(1557, 18) 	when volume = "0010" else
			to_signed(1168, 18) 	when volume = "0001" else 
			to_signed(876, 18); 
		
		
	mod_sample <= tmp_mod_sample;

end architecture;
