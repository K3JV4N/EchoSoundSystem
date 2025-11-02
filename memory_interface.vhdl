
library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

entity mem_ctrl is

	Port(clk,rstn,sample_en : in 		STD_LOGIC; 
        sram_data 			: inout 	SIGNED(15 downto 0);
        sample 				: in 		SIGNED(15 downto 0 );
        echo_dur 				: in 		UNSIGNED(3 downto 0);
        ce,oe,we,ub,lb 		: out 	STD_LOGIC;
        addr 					: out 	UNSIGNED(19 downto 0);
        echo_sample 			: out 	SIGNED(15 downto 0)      
		  );
		  
end entity;

architecture rtl of mem_ctrl is

	SIGNAL sram_head	: UNSIGNED(19 downto 0);
	SIGNAL rw 			: STD_LOGIC; --read = 1, write = 0
	SIGNAL data_reg 	: SIGNED(15 downto 0);
    
begin

	process(clk,rstn) is
	
	begin
	
		if(rstn = '0') then
			sram_head <= (others => '0');
			rw <= '1';
			sram_data <= (others => 'Z');
			
		elsif(rising_edge(clk)) then
		
			if sample_en = '0' then
				rw <= '1';
			else
				rw <= '0';
				sram_head <= sram_head + 1;
			end if;
			
			if rw = '1' then
				echo_sample <= sram_data;
			end if;
			
		end if;

	end process;     	


	ce <= '0'; -- Start SRAM	
	oe <= not rw;
	we <= rw; -- Disable/Enable Write

	lb <= '0'; -- Lower Byte
	ub <= '0'; -- Higher Byte

	addr <= sram_head - to_unsigned(to_integer(echo_dur)*6667*2,20) when rw = '1' else sram_head;
	sram_data <= sample when rw = '0' else (others=>'Z'); -- Z = high impedance
 
end architecture;
