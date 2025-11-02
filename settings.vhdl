library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity settings is

	Port(clk,rstn       		: IN   	STD_LOGIC;
		  setting_en     		: IN   	STD_LOGIC;
		  setting_code   		: IN   	STD_LOGIC_VECTOR(3 downto 0);
		  bs_en					: IN		STD_LOGIC;
		  volume_level   		: OUT  	UNSIGNED(3 downto 0);
		  balance_level  		: OUT  	SIGNED(3 downto 0);
		  mute           		: OUT  	STD_LOGIC;
		  echo_duration  		: OUT  	UNSIGNED(3 downto 0);
		  graphics       		: OUT  	UNSIGNED(2 downto 0);
		  echo_mute				: OUT		STD_LOGIC;
		  echo_volume_level	: OUT 	UNSIGNED(3 downto 0)
		  );

end entity;


architecture rtl of settings is

	SIGNAL tmp_volume_level     	: UNSIGNED(3 downto 0)  := (others => '0');
	SIGNAL tmp_balance_level    	: SIGNED(3 downto 0)    := (others => '0');
	SIGNAL tmp_mute					: STD_LOGIC			  		:= '0';
	SIGNAL tmp_echo_duration    	: UNSIGNED(3 downto 0)  := (others => '0');
	SIGNAL tmp_graphics         	: UNSIGNED(2 downto 0)  := (others => '0');
	SIGNAL tmp_echo_mute		  		: STD_LOGIC;
	SIGNAL blue_screen			  	: STD_LOGIC;
	SIGNAL tmp_echo_volume_level	: UNSIGNED(3 downto 0)  := (others => '0');

begin

	process(clk, setting_en, rstn) 

	begin

		if rstn = '0' then

			tmp_volume_level    		<= (others => '0');
			tmp_balance_level   		<= (others => '0');
			tmp_mute            		<= '0';
			tmp_echo_duration   		<= (others => '0');
			tmp_graphics        		<= (others => '0');
			tmp_echo_mute		  		<= '0';
			blue_screen 		  		<= '0';
			tmp_echo_volume_level 	<= (others => '0');

		elsif rising_edge(clk) then
			if (bs_en = '1' and tmp_mute = '0' and tmp_volume_level = "1111") or blue_screen = '1' then
				blue_screen <= '1';
				tmp_graphics <= "111"; --Blue_screen
				tmp_mute <= '1';
					
			elsif setting_en = '1' then

				if setting_code = "1011" then							--echo mute
					tmp_echo_mute <= not(tmp_echo_mute);	

				elsif setting_code = "1101" then						--echo +
				
					if not(tmp_echo_volume_level = "1111") then	
						tmp_echo_volume_level <= tmp_echo_volume_level + 1;
					end if;

				elsif setting_code = "1110" then						--echo -

					if not(tmp_echo_volume_level = "0000") then 
						tmp_echo_volume_level <= tmp_echo_volume_level - 1;
					end if;

				elsif setting_code = "0000" then        			--Volume up
				
					if not (tmp_volume_level = "1111") then
						tmp_volume_level <= tmp_volume_level + 1;
					end if;

				elsif setting_code = "0001" then     				--Volume down

					if not (tmp_volume_level = "0000") then
						tmp_volume_level <= tmp_volume_level - 1;
					end if;

				elsif setting_code = "0010" then     				--Balance right

					if not(tmp_balance_level =  "0101") then
						tmp_balance_level <= tmp_balance_level + 1;
					end if;

				elsif setting_code = "0011" then     				--Balance left

					if not(tmp_balance_level =  "1011") then
						tmp_balance_level <= tmp_balance_level - 1;
					end if;

				elsif setting_code = "0100" then     				--Mute toggle

					tmp_mute <= not tmp_mute;

				elsif setting_code = "0101" then     				--Longer duration

					if not(tmp_echo_duration =  "1111") then
						tmp_echo_duration <= tmp_echo_duration + 1;
					end if;

				elsif setting_code = "0110" then     				--Shorter duration

					if not (tmp_echo_duration =  "0000") then
						tmp_echo_duration <= tmp_echo_duration -1;
					end if;
					
				elsif  setting_code(3) = '1' then					--graphics
					tmp_graphics <= unsigned(setting_code(2 downto 0));  
				end if;
		
			  end if;
		  end if;

	end process;
	
	echo_volume_level 	<= tmp_echo_volume_level;
	echo_mute 		  		<= tmp_echo_mute;
	volume_level    		<= tmp_volume_level;
	balance_level   		<= tmp_balance_level;
	mute            		<= tmp_mute;
	echo_duration   		<= tmp_echo_duration;
	graphics        		<= tmp_graphics;

end architecture;