------- ce_gen.vhdl ------------
-- Author: 

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ce_gen is
  Port ( clk : in std_logic;
         rstn : in std_logic;
         ce : out std_logic := '0'); -- "clock enable" in 25 MHz, to match the video clock.
end entity;

architecture rtl of ce_gen is
	
	type stateFSM is (start, clk_on, clk_off);
	signal state, next_state: stateFSM;
	
begin

	p1 : process(clk, rstn) begin
		
		if rstn = '0' then
			state <= start;
		elsif rising_edge(clk) then
			state <= next_state;
		end if;
	
	end process;
	
	state_machine : process(state) begin
		
		case state is
			when start =>
				ce <= '0';
				next_state <= clk_on;
			When clk_on =>
				ce <= '0';
				next_state <= clk_off;
			when clk_off =>
				ce <= '1';
				next_state <= clk_on;
		end case;
		
	end process;

end architecture;
