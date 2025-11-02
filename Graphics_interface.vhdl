

------- Grafics_interface.vhdl ------------
-- Author: 	Nils Vilgot

library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

entity Grafics_interface is

  Port(hcnt    				: IN UNSIGNED(9 downto 0);
       vcnt    				: IN UNSIGNED(8 downto 0);
		 clk, rstn				: IN STD_LOGIC;
			
		 -- settings signals
		 volume_level   		: IN  UNSIGNED(3 downto 0);
		 balance_level  		: IN  SIGNED(3 downto 0);
		 mute           		: IN  STD_LOGIC;
		 echo_duration  		: IN  UNSIGNED(3 downto 0);
		 graphics       		: IN  UNSIGNED(2 downto 0);
		 echo_mute 				: IN 	STD_LOGIC;
		 echo_volume_level	: IN UNSIGNED(3 downto 0);

		 -- RAM signals
		 Pix_Data      		: OUT UNSIGNED(7 downto 0) := (others => '1')
		 );
			
end entity;
	
architecture rtl of Grafics_interface is
	signal pix_d	 : UNSIGNED(6 downto 0) := (others => '1');
	SIGNAL sfv 		 : UNSIGNED(9 downto 0);
	SIGNAL sfe		 : UNSIGNED(9 downto 0);
	SIGNAL sfb_l	 : UNSIGNED(9 downto 0);
	SIGNAL sfb_r	 : UNSIGNED(9 downto 0);
	SIGNAL sfe_v	 : UNSIGNED(9 downto 0);	
begin

	process(clk, rstn)
	
		constant x_offset : INTEGER := 40;
		constant y_offset : INTEGER := 30;
		constant scale 	: INTEGER := 5; -- pixels per module
		
	begin
	
		if (rstn = '0') then
			pix_d <= (others => '0'); 
		elsif rising_edge(clk) then
		-- här börjar ifsats-delen, titta på egen risk!
			--
			if graphics = "111" then
				if vcnt > 0 and vcnt < 100 then
					if (vcnt > 40 and vcnt < 46) or (vcnt > 89 and vcnt < 95) then
						if (hcnt > 63 and hcnt < 68) then
							pix_d <= "1111111"; --vit
						else
							pix_d <= "0000011"; --blå
						end if;	
					elsif (vcnt > 45 and vcnt < 52) or (vcnt > 83 and vcnt < 90) then
						if (hcnt > 60 and hcnt < 65) then
							pix_d <= "1111111"; --vit
						else
							pix_d <= "0000011"; --blå
						end if;
					elsif (vcnt > 50 and vcnt < 55) or (vcnt > 80 and vcnt < 85) then
						if (hcnt > 40 and hcnt < 45) or (hcnt > 57 and hcnt < 62) then
							pix_d <= "1111111"; --vit
						else
							pix_d <= "0000011"; --blå
						end if;
					elsif (vcnt > 53 and vcnt < 82) then
						if (hcnt > 55 and hcnt < 60) then
							pix_d <= "1111111"; --vit
						else
							pix_d <= "0000011"; --blå
						end if;
					else
						pix_d <= "0000011"; --blå
					end if;
				else
					-----------------
					pix_d <= "0000011";

		 -- row 0
		 if (vcnt > 435) and (vcnt < 440) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 1
		 if (vcnt > 430) and (vcnt < 435) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 2
		 if (vcnt > 425) and (vcnt < 430) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 3
		 if (vcnt > 420) and (vcnt < 425) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 4
		 if (vcnt > 415) and (vcnt < 420) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 5
		 if (vcnt > 410) and (vcnt < 415) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "0000000";
			  else
					null;
			  end if;
		 end if;

		 -- row 6
		 if (vcnt > 405) and (vcnt < 410) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 7
		 if (vcnt > 400) and (vcnt < 405) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "0000000";
			  else
					null;
			  end if;
		 end if;

		 -- row 8
		 if (vcnt > 395) and (vcnt < 400) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "0000000";
			  else
					null;
			  end if;
		 end if;

		 -- row 9
		 if (vcnt > 390) and (vcnt < 395) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "0000000";
			  else
					null;
			  end if;
		 end if;

		 -- row 10
		 if (vcnt > 385) and (vcnt < 390) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 11
		 if (vcnt > 380) and (vcnt < 385) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 12
		 if (vcnt > 375) and (vcnt < 380) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "0000000";
			  else
					null;
			  end if;
		 end if;

		 -- row 13
		 if (vcnt > 370) and (vcnt < 375) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 14
		 if (vcnt > 365) and (vcnt < 370) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 15
		 if (vcnt > 360) and (vcnt < 365) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 16
		 if (vcnt > 355) and (vcnt < 360) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "0000000";
			  else
					null;
			  end if;
		 end if;

		 -- row 17
		 if (vcnt > 350) and (vcnt < 355) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "0000000";
			  else
					null;
			  end if;
		 end if;

		 -- row 18
		 if (vcnt > 345) and (vcnt < 350) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "0000000";
			  else
					null;
			  end if;
		 end if;

		 -- row 19
		 if (vcnt > 340) and (vcnt < 345) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 20
		 if (vcnt > 335) and (vcnt < 340) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 21
		 if (vcnt > 330) and (vcnt < 335) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 22
		 if (vcnt > 325) and (vcnt < 330) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 23
		 if (vcnt > 320) and (vcnt < 325) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 24
		 if (vcnt > 315) and (vcnt < 320) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 25
		 if (vcnt > 310) and (vcnt < 315) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		 end if;

		 -- row 26
		 if (vcnt > 305) and (vcnt < 310) then
			  if ((hcnt > 40) and (hcnt < 45)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 45) and (hcnt < 50)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 50) and (hcnt < 55)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 55) and (hcnt < 60)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 60) and (hcnt < 65)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 65) and (hcnt < 70)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 70) and (hcnt < 75)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 75) and (hcnt < 80)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 80) and (hcnt < 85)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 85) and (hcnt < 90)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 90) and (hcnt < 95)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 95) and (hcnt < 100)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 100) and (hcnt < 105)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 105) and (hcnt < 110)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 110) and (hcnt < 115)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 115) and (hcnt < 120)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 120) and (hcnt < 125)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 125) and (hcnt < 130)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 130) and (hcnt < 135)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 135) and (hcnt < 140)) then
					pix_d <= "0000000";
			  elsif ((hcnt > 140) and (hcnt < 145)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 145) and (hcnt < 150)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 150) and (hcnt < 155)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 155) and (hcnt < 160)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 160) and (hcnt < 165)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 165) and (hcnt < 170)) then
					pix_d <= "1111111";
			  elsif ((hcnt > 170) and (hcnt < 175)) then
					pix_d <= "1111111";
			  else
					null;
			  end if;
		  end if;

						-----------------
		end if;
				else
					--=====================================================================================================================================
					--KOLLA EJ, TEXT
					--=====================================================================================================================================
					---------------------------------------------------------------------------------------------------------------------------------------"1"
					 if vcnt > 33 and vcnt < 38 then
                     -----------------------------------------------"V"
                        if ((hcnt > 40) and (hcnt < 45)) or ((hcnt > 53) and (hcnt < 58)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                     -----------------------------------------------"O"
                        elsif (hcnt > 61) and (hcnt < 76) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                     -----------------------------------------------"L
                        elsif (hcnt > 79) and (hcnt < 84) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                    -----------------------------------------------"U"
                        elsif ((hcnt > 96) and (hcnt < 101)) or ((hcnt > 109) and (hcnt < 114)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                    ------------------------------------------------"M"
                    elsif ((hcnt > 115) and (hcnt < 125)) or ((hcnt > 132) and (hcnt < 142)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                    ------------------------------------------ E top bar
                        elsif (hcnt > 145) and (hcnt < 162) then
                            pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
                     -----------------------------------------------
                        else
                            pix_d <= ("1111111" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                        end if;
 
                     -------------------------------------------------------------------------------------------------------------------------------------------------"2"  
                     elsif vcnt > 37 and vcnt < 42 then
                     -----------------------------------------------"V"
                        if ((hcnt > 40) and (hcnt < 45)) or ((hcnt > 53) and (hcnt < 58)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                     -----------------------------------------------"O"
                        elsif ((hcnt > 61) and (hcnt < 66)) or ((hcnt > 71) and (hcnt < 76)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                     -----------------------------------------------"L
                        elsif (hcnt > 79) and (hcnt < 84) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                            -----------------------------------------------"U"
                        elsif ((hcnt > 96) and (hcnt < 101)) or ((hcnt > 109) and (hcnt < 114)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                            ------------------------------------------------"M"
                        elsif ((hcnt > 115) and (hcnt < 120)) or ((hcnt > 123) and (hcnt < 128)) or ((hcnt > 130) and (hcnt < 135)) or ((hcnt > 137) and (hcnt < 142))  then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                            -- E top bar
                        elsif (hcnt > 145) and (hcnt < 150) then
                            pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
                     -----------------------------------------------
                        else
                            pix_d <= ("1111111" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                        end if;
 
                     -------------------------------------------------------------------------------------------------------------------------------------------------"3"
                     elsif vcnt > 41 and vcnt < 46 then
                     ------------------------------------------------------"V"
                        if ((hcnt > 40) and (hcnt < 45)) or ((hcnt > 53) and (hcnt < 58)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                    --------------------------------------------------------"O"
                        elsif ((hcnt > 61) and (hcnt < 66)) or ((hcnt > 71) and (hcnt < 76)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                    --------------------------------------------------------"L"
                        elsif (hcnt > 79) and (hcnt < 84) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                    --------------------------------------------------------"U"
                        elsif ((hcnt > 96) and (hcnt < 101)) or ((hcnt > 109) and (hcnt < 114)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                    --------------------------------------------------------"M"
                        elsif ((hcnt > 115) and (hcnt < 120)) or ((hcnt > 125) and (hcnt < 133)) or ((hcnt > 137) and (hcnt < 142)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                    ------------------------------------------------------- "E"
                        elsif (hcnt > 145) and (hcnt < 162) then
                            pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
                     -----------------------------------------------
                        else
                            pix_d <= ("1111111" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                        end if;
 
                     -------------------------------------------------------------------------------------------------------------------------------------------------"4"
                     elsif vcnt > 45 and vcnt < 50 then
                     -----------------------------------------------"V"
                        if ((hcnt > 43) and (hcnt < 48)) or ((hcnt > 50) and (hcnt < 55)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                     -----------------------------------------------"O"
                        elsif ((hcnt > 61) and (hcnt < 66)) or ((hcnt > 71) and (hcnt < 76)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                     -----------------------------------------------"L
                        elsif (hcnt > 79) and (hcnt < 84) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                        -----------------------------------------------"U"
                        elsif ((hcnt > 96) and (hcnt < 101)) or ((hcnt > 109) and (hcnt < 114)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                        ------------------------------------------------"M"
                        elsif ((hcnt > 115) and (hcnt < 120)) or ((hcnt > 137) and (hcnt < 142)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                        ----------------------------------------------- "E"
                        elsif (hcnt > 145) and (hcnt < 150) then
                            pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
                     -----------------------------------------------        
                        else
                            pix_d <= ("1111111" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                        end if;
 
                     -------------------------------------------------------------------------------------------------------------------------------------------------"5"  
                     elsif vcnt > 49 and vcnt < 54 then
                     -----------------------------------------------"V"
                        if (hcnt > 46) and (hcnt < 52) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                     -----------------------------------------------"O"
                        elsif (hcnt > 61) and (hcnt < 76) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                     -----------------------------------------------"L
                        elsif (hcnt > 79) and (hcnt < 93) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                        -----------------------------------------------"U"
                        elsif (hcnt > 96) and (hcnt < 114) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                        ------------------------------------------------"M"
                        elsif ((hcnt > 115) and (hcnt < 120)) or ((hcnt > 137) and (hcnt < 142)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                    ------------------------------------------------------ "E"
                        elsif (hcnt > 145) and (hcnt < 162) then
                            pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
                     -----------------------------------------------
                        else
                            pix_d <= ("1111111" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
                        end if;

						---------------------------------------------------------------------------------------------------------------------------------------------------
						--===============================================ECHO==============================================================================================	
						---------------------------------------------------------------------------------------------------------------------------------------------------"ROW 1"
						-- vcnt top row
					elsif vcnt > 174 and vcnt < 179 then
						-- E top bar
						if (hcnt > 39) and (hcnt < 56) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- C top bar
						elsif (hcnt > 59) and (hcnt < 76) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- H verticals (left + right)
						elsif ((hcnt > 79) and (hcnt < 84)) or ((hcnt > 91) and (hcnt < 96)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- O top bar
						elsif (hcnt > 99) and (hcnt < 116) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						else
							pix_d <= ("1111111" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						end if;

					 -------------------------------------------------------------------------------------------------------------------------------------------------"ROW 2"
					 -- vcnt upper-mid row
					elsif vcnt > 178 and vcnt < 183 then
						-- E left vertical
						if (hcnt > 39) and (hcnt < 44) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- C left vertical
						elsif (hcnt > 59) and (hcnt < 64) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- H left + right verticals
						elsif ((hcnt > 79) and (hcnt < 84)) or ((hcnt > 91) and (hcnt < 96)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- O left + right verticals
						elsif ((hcnt > 99) and (hcnt < 104)) or ((hcnt > 111) and (hcnt < 116)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						else
							pix_d <= ("1111111" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						end if;

					 -------------------------------------------------------------------------------------------------------------------------------------------------"ROW 3"
					 -- vcnt middle row (E middle bar, H center bar)
					elsif vcnt > 182 and vcnt < 187 then
						-- E middle bar
						if (hcnt > 39) and (hcnt < 56) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- C left vertical (continued)
						elsif (hcnt > 59) and (hcnt < 64) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- H full middle bar (connect left-right)
						elsif (hcnt > 79) and (hcnt < 96) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- O sides (middle)
						elsif ((hcnt > 99) and (hcnt < 104)) or ((hcnt > 111) and (hcnt < 116)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						else
							pix_d <= ("1111111" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						end if;

					 -------------------------------------------------------------------------------------------------------------------------------------------------"ROW 4"
					 -- vcnt lower-mid row
					elsif vcnt > 186 and vcnt < 191 then
						-- E left vertical (lower)
						if (hcnt > 39) and (hcnt < 44) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- C left vertical (lower)
						elsif (hcnt > 59) and (hcnt < 64) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- H left + right verticals
						elsif ((hcnt > 79) and (hcnt < 84)) or ((hcnt > 91) and (hcnt < 96)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- O left + right verticals
						elsif ((hcnt > 99) and (hcnt < 104)) or ((hcnt > 111) and (hcnt < 116)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						else
							pix_d <= ("1111111" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						end if;

					 -------------------------------------------------------------------------------------------------------------------------------------------------"ROW 5"
					 -- vcnt bottom row
					elsif vcnt > 190 and vcnt < 195 then
						-- E bottom bar
						if (hcnt > 39) and (hcnt < 56) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- C bottom bar
						elsif (hcnt > 59) and (hcnt < 76) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- H left + right verticals (base)
						elsif ((hcnt > 79) and (hcnt < 84)) or ((hcnt > 91) and (hcnt < 96)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- O bottom bar
						elsif (hcnt > 99) and (hcnt < 116) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						else
							pix_d <= ("1111111" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						end if;
						-- ==========================================================================================================================================
						------------------------------------------------------ BALANCE ------------------------------------------------------------------------------ 
						-- ==========================================================================================================================================
						---------------------------------------------------------------------------------------------------------------------------------------------"ROW 1"
					elsif vcnt > 395 and vcnt < 400 then
						-- B top bar
						if (hcnt > 239) and (hcnt < 255) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--A	
						elsif (hcnt > 260) and (hcnt < 276) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--L	
						elsif (hcnt > 281)	 and (hcnt < 286 ) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--A	
						elsif (hcnt > 301) and (hcnt < 317) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--N
						 elsif ((hcnt > 321) and (hcnt < 331)) or ((hcnt > 338 ) and (hcnt < 343)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
						--C
						elsif (hcnt > 348) and (hcnt < 365) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--E
						elsif (hcnt > 370) and (hcnt < 386) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						else
							pix_d <= ("1111111" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						end if;

					 -------------------------------------------------------------------------------------------------------------------------------------------------"ROW 2"
					 -- vcnt upper-mid row
					elsif vcnt > 399 and vcnt < 404 then
						-- B left vertical
						if (((hcnt > 239) and (hcnt < 244)) or ((hcnt > 251) and (hcnt < 256))) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--A	
						elsif ((((hcnt > 260) and (hcnt < 265)) or ((hcnt > 271) and (hcnt < 276)))) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--L
						elsif (hcnt > 281)	 and (hcnt < 286 ) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--A	
						elsif (((hcnt > 301) and (hcnt < 306)) or ((hcnt > 312) and (hcnt < 317))) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--N
						elsif ((hcnt > 321) and (hcnt < 326)) or ((hcnt > 328) and (hcnt < 333)) or ((hcnt > 338 ) and (hcnt < 343)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
						--C
						elsif (hcnt > 348) and (hcnt < 353) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--E
						elsif (hcnt > 370) and (hcnt < 375) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));				
						else
							pix_d <= ("1111111" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						end if;

					 -------------------------------------------------------------------------------------------------------------------------------------------------"ROW 3"
					 -- vcnt middle row 
					elsif vcnt > 403 and vcnt < 408 then
						-- B middle bar
						if (hcnt > 239) and (hcnt < 254) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--A	
						elsif (hcnt > 260) and (hcnt < 276) then	
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--L	
						elsif (hcnt > 281)	 and (hcnt < 286 ) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--A	
						elsif (hcnt > 301) and (hcnt < 317) then	
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--N
						elsif ((hcnt > 321) and (hcnt < 326)) or ((hcnt > 330) and (hcnt < 335)) or ((hcnt > 338 ) and (hcnt < 343)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
						--C
						elsif (hcnt > 348) and (hcnt < 353) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));		
						--E
						elsif (hcnt > 370) and (hcnt < 386) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));		
						else
							pix_d <= ("1111111" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						end if;

					 -------------------------------------------------------------------------------------------------------------------------------------------------"ROW 4"
					 -- vcnt lower-mid row
					elsif vcnt > 407 and vcnt < 413 then
						-- B left vertical (lower)
						if (((hcnt > 239) and (hcnt < 244)) or ((hcnt > 251) and (hcnt < 256))) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--A	
						elsif ((((hcnt > 260) and (hcnt < 265)) or ((hcnt > 271) and (hcnt < 276)))) then	
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--L	
						elsif (hcnt > 281)	 and (hcnt < 286 ) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--A	
						elsif (((hcnt > 301) and (hcnt < 306)) or ((hcnt > 312) and (hcnt < 317))) then	
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));		
						--N
						elsif ((hcnt > 321) and (hcnt < 326)) or ((hcnt > 333) and (hcnt < 338)) or ((hcnt > 338 ) and (hcnt < 343)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));	
						--C
						elsif (hcnt > 348) and (hcnt < 353) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--E
						elsif (hcnt > 370) and (hcnt < 375) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));			
						else
							pix_d <= ("1111111" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						end if;

					 -------------------------------------------------------------------------------------------------------------------------------------------------"ROW 5"
					 -- vcnt bottom row
					elsif vcnt > 412 and vcnt < 417 then
						-- B bottom bar
						if (hcnt > 239) and (hcnt < 255) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--A	
						elsif ((hcnt > 260) and (hcnt < 265)) or ((hcnt > 271) and (hcnt < 276)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--L	
						elsif (hcnt > 281)	and (hcnt < 297) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--A	
						elsif (((hcnt > 301) and (hcnt < 306)) or ((hcnt > 312) and (hcnt < 317))) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--N
						elsif ((hcnt > 321) and (hcnt < 326)) or ((hcnt > 336 ) and (hcnt < 343)) then
                            pix_d <= ("0000000" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));		
						--C
						elsif (hcnt > 348) and (hcnt < 365) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--E
						elsif (hcnt > 370) and (hcnt < 386) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));					
						else
							pix_d <= ("1111111" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						end if;

					-- ==========================================================================================================================================
					----------------------------------------------------- ECHO VOLUME --------------------------------------------------------------------------- 
					-- ==========================================================================================================================================			
					elsif vcnt > 270 and vcnt < 275 then
						-- E top bar
						if (hcnt > 39) and (hcnt < 56) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- C top bar
						elsif (hcnt > 59) and (hcnt < 76) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- H verticals (left + right)
						elsif ((hcnt > 79) and (hcnt < 84)) or ((hcnt > 91) and (hcnt < 96)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- O top bar
						elsif (hcnt > 99) and (hcnt < 116) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--V	------------------------------------------------------------------------------------------------------------------------------
						elsif ((hcnt > 125) and (hcnt < 130)) or ((hcnt > 138 and hcnt < 143)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- O top bar
						elsif (hcnt > 146) and (hcnt < 163) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--L 	
						elsif (hcnt > 166) and (hcnt < 171) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--U
						elsif ((hcnt > 186) and (hcnt < 191)) or ((hcnt > 199) and (hcnt < 204)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--M
						elsif ((hcnt > 207) and (hcnt < 212)) or ((hcnt > 220) and (hcnt < 225)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--E 	
						elsif (hcnt > 228) and (hcnt < 244) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						else
							pix_d <= ("1111111" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						end if;

					 -------------------------------------------------------------------------------------------------------------------------------------------------"ROW 2"
					 -- vcnt upper-mid row
					elsif vcnt > 274 and vcnt < 279 then
						-- E left vertical
						if (hcnt > 39) and (hcnt < 44) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- C left vertical
						elsif (hcnt > 59) and (hcnt < 64) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- H left + right verticals
						elsif ((hcnt > 79) and (hcnt < 84)) or ((hcnt > 91) and (hcnt < 96)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- O left + right verticals
						elsif ((hcnt > 99) and (hcnt < 104)) or ((hcnt > 111) and (hcnt < 116)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-------------------------------------------------------------------------------------------------------------------------------------------
						--V	
						elsif ((hcnt > 125) and (hcnt < 130)) or ((hcnt > 138 and hcnt < 143)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- O
						elsif ((hcnt > 146) and (hcnt < 151)) or ((hcnt > 158) and (hcnt < 163)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--L 	
						elsif (hcnt > 166) and (hcnt < 171) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--U
						elsif ((hcnt > 186) and (hcnt < 191)) or ((hcnt > 199) and (hcnt < 204)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--M
						elsif ((hcnt > 207) and (hcnt < 212+3)) or ((hcnt > 220-3) and (hcnt < 225)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--E 	
						elsif (hcnt > 228) and (hcnt < 233) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));			
						else
							pix_d <= ("1111111" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						end if;

					 -------------------------------------------------------------------------------------------------------------------------------------------------"ROW 3"
					 -- vcnt middle row (E middle bar, H center bar)
					elsif vcnt > 278 and vcnt < 283 then
						-- E middle bar
						if (hcnt > 39) and (hcnt < 56) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- C left vertical (continued)
						elsif (hcnt > 59) and (hcnt < 64) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- H full middle bar (connect left-right)
						elsif (hcnt > 79) and (hcnt < 96) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- O sides (middle)
						elsif ((hcnt > 99) and (hcnt < 104)) or ((hcnt > 111) and (hcnt < 116)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-----------------------------------------------------------------------------------------------------------------------	
						--V 		
						elsif ((hcnt > 125) and (hcnt < 130)) or ((hcnt > 138 and hcnt < 143)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- O
						elsif ((hcnt > 146) and (hcnt < 151)) or ((hcnt > 158) and (hcnt < 163)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--L 	
						elsif (hcnt > 166) and (hcnt < 171) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--U
						elsif ((hcnt > 186) and (hcnt < 191)) or ((hcnt > 199) and (hcnt < 204)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--M
						elsif ((hcnt > 207) and (hcnt < 212)) or ((hcnt > 214) and (hcnt < 218)) or ((hcnt > 220) and (hcnt < 225)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--E 	
						elsif (hcnt > 228) and (hcnt < 244) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));								
						else
							pix_d <= ("1111111" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						end if;

					 -------------------------------------------------------------------------------------------------------------------------------------------------"ROW 4"
					 -- vcnt lower-mid row
					elsif vcnt > 282 and vcnt < 287 then
						-- E left vertical (lower)
						if (hcnt > 39) and (hcnt < 44) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- C left vertical (lower)
						elsif (hcnt > 59) and (hcnt < 64) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- H left + right verticals
						elsif ((hcnt > 79) and (hcnt < 84)) or ((hcnt > 91) and (hcnt < 96)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- O left + right verticals
						elsif ((hcnt > 99) and (hcnt < 104)) or ((hcnt > 111) and (hcnt < 116)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--V	
						elsif ((hcnt > 128) and (hcnt < 133)) or ((hcnt > 135 and hcnt < 140)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- O
						elsif ((hcnt > 146) and (hcnt < 151)) or ((hcnt > 158) and (hcnt < 163)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));		
						--L 	
						elsif (hcnt > 166) and (hcnt < 171) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--U
						elsif ((hcnt > 186) and (hcnt < 191)) or ((hcnt > 199) and (hcnt < 204)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--M
						elsif ((hcnt > 207) and (hcnt < 212)) or ((hcnt > 220) and (hcnt < 225)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--E 	
						elsif (hcnt > 228) and (hcnt < 233) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						else	
							pix_d <= ("1111111" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						end if;

					 -------------------------------------------------------------------------------------------------------------------------------------------------"ROW 5"
					 -- vcnt bottom row
					elsif vcnt > 286 and vcnt < 291 then
						-- E bottom bar
						if (hcnt > 39) and (hcnt < 56) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- C bottom bar
						elsif (hcnt > 59) and (hcnt < 76) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- H left + right verticals (base)
						elsif ((hcnt > 79) and (hcnt < 84)) or ((hcnt > 91) and (hcnt < 96)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- O bottom bar
						elsif (hcnt > 99) and (hcnt < 116) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--V ---------------------------------------------------------------------------------------------------------
						elsif (hcnt > 131) and (hcnt < 137) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						-- O bottom bar
						elsif (hcnt > 146) and (hcnt < 163) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--L 	
						elsif (hcnt > 166) and (hcnt < 183) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--U
						elsif ((hcnt > 186) and (hcnt < 204)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						--M
						elsif ((hcnt > 207) and (hcnt < 212)) or ((hcnt > 220) and (hcnt < 225)) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));	
						--E 	
						elsif (hcnt > 228) and (hcnt < 244) then
							pix_d <= ("0000000" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));			
						else
							pix_d <= ("1111111" xor (graphics(2)&graphics(2)&graphics(1)&graphics(1)&graphics(1)&graphics(0)&graphics(0)));
						end if;
					

					--==========================================================================================			
					-- Settings, volume bar, echo bar, balance bar			
					--==========================================================================================
					---------------------------------------------------------------------VOLUME
					elsif vcnt > 55 and vcnt < 130  then -- inuti zonen för volume
						if hcnt < sfv then--34 * volume_level then --resize(60 * volume_level, 10)
							if mute = '1' then
								pix_d <= "1100000"; --röd
							else
								pix_d <= ("0101001" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));	
							end if;
						else 
							pix_d <= ("1111111" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0))); -- (pix_d(6 downto 4) and graphics) & (pix_d(3 downto 1) and graphics) & '1';
						end if;
					------------------------------------------------------------------ BALANCE
					elsif vcnt > 424 and vcnt < 482 then 
						if hcnt > sfb_l and hcnt < 320 then
							pix_d <= ("0111100" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
							
						elsif hcnt < sfb_r and hcnt > 320 then					
							pix_d <= ("0011110" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
							
						else 	
							pix_d <= ("1111111" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0))); -- (pix_d(6 downto 4) and graphics) & (pix_d(3 downto 1) and graphics) & '1';
						end if;
					-----------------------------------------------------------------ECHO VOLUME
					elsif vcnt > 295 and vcnt < 345 then
						if hcnt < sfe_v then
							if echo_mute = '1' then
								pix_d <= "1100000"; --röd
							else
								pix_d <= ("0000011" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));
							end if;	
					 	else 
					 		pix_d <= ("1111111" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0))); 
					 	end if;						
					----------------------------------------------------------------ECHO DUR
					elsif vcnt > 200 and vcnt < 250 then
					 	if hcnt < sfe then
					 		pix_d <= ("0000011" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0)));	
					 	else 
					 		pix_d <= ("1111111" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0))); -- (pix_d(6 downto 4) and graphics) & (pix_d(3 downto 1) and graphics) & '1';
					 	end if;
					 else 
					 	pix_d <= ("1111111" xor (graphics(2) & graphics(2) & graphics(1) & graphics(1) & graphics(1) & graphics(0) & graphics(0))); --(pix_d(6 downto 4) and graphics) & (pix_d(3 downto 1) and graphics) & '1';
					 end if;
					 	
				end if;
			end if;
		end process;
		
	
		
	Pix_data(7) <= '1';
	Pix_Data(6 downto 0) <= pix_d;
	
	
sfv <= 	to_unsigned(0, 10) 	when volume_level = "0000" else
			to_unsigned(40, 10) 	when volume_level = "0001" else
			to_unsigned(80, 10) 	when volume_level = "0010" else
			to_unsigned(120, 10) when volume_level = "0011" else
			to_unsigned(160, 10) when volume_level = "0100" else
			to_unsigned(200, 10) when volume_level = "0101" else
			to_unsigned(240, 10) when volume_level = "0110" else
			to_unsigned(280, 10) when volume_level = "0111" else
			to_unsigned(320, 10) when volume_level = "1000" else
			to_unsigned(360, 10) when volume_level = "1001" else
			to_unsigned(400, 10) when volume_level = "1010" else
			to_unsigned(440, 10) when volume_level = "1011" else
			to_unsigned(480, 10) when volume_level = "1100" else
			to_unsigned(520, 10) when volume_level = "1101" else
			to_unsigned(560, 10) when volume_level = "1110" else
			to_unsigned(600, 10);

sfe <= 	to_unsigned(0, 10) 	when echo_duration = "0000" else
			to_unsigned(40, 10) 	when echo_duration = "0001" else
			to_unsigned(80, 10) 	when echo_duration = "0010" else
			to_unsigned(120, 10) when echo_duration = "0011" else
			to_unsigned(160, 10) when echo_duration = "0100" else
			to_unsigned(200, 10) when echo_duration = "0101" else
			to_unsigned(240, 10) when echo_duration = "0110" else
			to_unsigned(280, 10) when echo_duration = "0111" else
			to_unsigned(320, 10) when echo_duration = "1000" else
			to_unsigned(360, 10) when echo_duration = "1001" else
			to_unsigned(400, 10) when echo_duration = "1010" else
			to_unsigned(440, 10) when echo_duration = "1011" else
			to_unsigned(480, 10) when echo_duration = "1100" else
			to_unsigned(520, 10) when echo_duration = "1101" else
			to_unsigned(560, 10) when echo_duration = "1110" else
			to_unsigned(600, 10);
			
sfb_l <= to_unsigned(150, 10) when balance_level = "0101" else
			to_unsigned(167, 10) when balance_level = "0100" else
			to_unsigned(184, 10) when balance_level = "0011" else
			to_unsigned(201, 10) when balance_level = "0010" else
			to_unsigned(218, 10) when balance_level = "0001" else
			to_unsigned(235, 10) when balance_level = "0000" else
			to_unsigned(252, 10) when balance_level = "1111" else
			to_unsigned(269, 10) when balance_level = "1110" else
			to_unsigned(286, 10) when balance_level = "1101" else
			to_unsigned(303, 10) when balance_level = "1100" else
			to_unsigned(320, 10);
			
sfb_r <=	to_unsigned(320, 10) when balance_level = "0101" else
			to_unsigned(337, 10) when balance_level = "0100" else
			to_unsigned(354, 10) when balance_level = "0011" else
			to_unsigned(371, 10) when balance_level = "0010" else
			to_unsigned(388, 10) when balance_level = "0001" else
			to_unsigned(405, 10) when balance_level = "0000" else
			to_unsigned(422, 10) when balance_level = "1111" else
			to_unsigned(439, 10) when balance_level = "1110" else
			to_unsigned(456, 10) when balance_level = "1101" else
			to_unsigned(473, 10) when balance_level = "1100" else
			to_unsigned(490, 10);
			
sfe_v <= to_unsigned(0, 10) 	when echo_volume_level = "0000" else
			to_unsigned(40, 10) 	when echo_volume_level = "0001" else
			to_unsigned(80, 10) 	when echo_volume_level = "0010" else
			to_unsigned(120, 10) when echo_volume_level = "0011" else
			to_unsigned(160, 10) when echo_volume_level = "0100" else
			to_unsigned(200, 10) when echo_volume_level = "0101" else
			to_unsigned(240, 10) when echo_volume_level = "0110" else
			to_unsigned(280, 10) when echo_volume_level = "0111" else
			to_unsigned(320, 10) when echo_volume_level = "1000" else
			to_unsigned(360, 10) when echo_volume_level = "1001" else
			to_unsigned(400, 10) when echo_volume_level = "1010" else
			to_unsigned(440, 10) when echo_volume_level = "1011" else
			to_unsigned(480, 10) when echo_volume_level = "1100" else
			to_unsigned(520, 10) when echo_volume_level = "1101" else
			to_unsigned(560, 10) when echo_volume_level = "1110" else
			to_unsigned(600, 10);		

	
	
end architecture;
