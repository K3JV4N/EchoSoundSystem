library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;
 
entity echo is

	port(clk, rstn  			: IN STD_LOGIC;
		  ADC, echo_sample 	: IN SIGNED(15 downto 0);
		  echo_mute 			: IN STD_LOGIC;
		  echo_volume			: IN UNSIGNED(3 downto 0);
		  new_sample, DAC 	: OUT SIGNED(15 downto 0));
	 
end entity;
 
architecture echo_arch of echo is

	SIGNAL output_dac : SIGNED(15 downto 0);
   SIGNAL check 		: STD_LOGIC;
	SIGNAL sf 			: SIGNED(17 downto 0);
	
begin

	process(clk,rstn)

		variable sample_sum : SIGNED(16 downto 0);

	begin

		if rstn = '0' then
			sample_sum := (others => '0');
		elsif rising_edge(clk) then

			sample_sum := resize(ADC,17);
			if echo_mute = '0' then
				sample_sum := sample_sum + resize(shift_right(sf*echo_sample,16),17);
			end if;

			output_dac <= sample_sum(16 downto 1);

		end if;
		
	end process;


	new_sample <= output_dac;
	DAC <= output_dac;

	sf <= to_signed(65536, 18) when echo_volume = "1111" else
			to_signed(49152, 18) when echo_volume = "1110" else
			to_signed(36864, 18) when echo_volume = "1101" else
			to_signed(27648, 18) when echo_volume = "1100" else
			to_signed(20736, 18) when echo_volume = "1011" else
			to_signed(15552, 18) when echo_volume = "1010" else
			to_signed(11664, 18) when echo_volume = "1001" else
			to_signed(8748, 18)  when echo_volume = "1000" else
			to_signed(6561, 18)  when echo_volume = "0111" else
			to_signed(4921, 18)  when echo_volume = "0110" else
			to_signed(3691, 18)  when echo_volume = "0101" else
			to_signed(2768, 18)  when echo_volume = "0100" else
			to_signed(2076, 18)  when echo_volume = "0011" else
			to_signed(1557, 18)  when echo_volume = "0010" else
			to_signed(1168, 18)  when echo_volume = "0001" else 
			to_signed(876, 18);

end architecture;


		
		