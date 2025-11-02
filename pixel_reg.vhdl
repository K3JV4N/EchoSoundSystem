------- pixel_reg.vhdl ------------
-- Author: 

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pixel_reg is
  Port ( clk, rstn     : in std_logic;
         pixcode       : out unsigned(7 downto 0);
         -- Pixel signal
         pixel_byte : in unsigned(7 downto 0));
end entity;

architecture rtl of pixel_reg is

	signal pixout : unsigned(7 downto 0); -- TMP for pixcode
	
begin
	
	process(clk, rstn) begin
	
		if rstn = '0' then
			pixout <= (others => '0');
		elsif rising_edge(clk) then
			pixout <= pixel_byte;
		end if;
	end process;
	
pixcode <= pixout;
end architecture;
