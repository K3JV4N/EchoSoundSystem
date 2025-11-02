library IEEE;
use IEEE.STD_LOGIC_1164.all;


entity KB_Interface is

	Port(rstn, clk				: IN STD_LOGIC;
		  PS2_DAT, PS2_CLK 	: IN STD_LOGIC;
		  set_en					: OUT STD_LOGIC;
		  set_code 				: OUT STD_LOGIC_VECTOR(3 downto 0)
		  );
			
end entity;

architecture rtl of KB_Interface is

	SIGNAL PS2_CLK2		: STD_LOGIC;
	SIGNAL PS2_CLK2_OLD	: STD_LOGIC;
	SIGNAL PS2_DAT2		: STD_LOGIC;
	SIGNAL detected_fall	: STD_LOGIC;
	SIGNAL PS2_byte_en	: STD_LOGIC;
	SIGNAL E0				: STD_LOGIC;
	SIGNAL F0 				: STD_LOGIC;
	
	SIGNAL set_eni			: STD_LOGIC := '0';
	SIGNAL PS2_byte 		: STD_LOGIC_VECTOR(7 downto 0);	
	SIGNAL scancode      : STD_LOGIC_VECTOR(9 downto 0); 
	SIGNAL set_codei		: STD_LOGIC_VECTOR(3 downto 0);
	SIGNAL shiftreg 	   : STD_LOGIC_VECTOR(9 downto 0) := (others=> '1'); 
	

begin
	  	  
	-- Process 1: synchornize the input
	p1 : process(clk)
	
	begin
	
		if rising_edge(clk) then
			  PS2_CLK2_OLD <= PS2_CLK2;
			  PS2_CLK2 <= PS2_CLK;		  
			  PS2_DAT2 <= PS2_DAT;
		
		end if;
		
	end process;
	
	detected_fall <= not(PS2_CLK2) AND PS2_CLK2_OLD;

	-- Process 2: handle shiftreg:
	p2: process(clk, rstn) 
	
	begin
	
		if (rstn = '0') then
			shiftreg <= (others => '1');		--insert reset values ) then 	
		
		elsif rising_edge(clk) then
		
			if detected_fall = '1' then
				shiftreg(8 downto 0) <= shiftreg(9 downto 1);		 -- assign shift registers
				shiftreg(9) <= PS2_DAT2;			
				PS2_byte <= shiftreg(8 downto 1);	
				PS2_byte_en <= not(shiftreg(0));
				
			elsif(PS2_byte_en = '1') then  
				shiftreg <= (others => '1');			--insert reset values 
				PS2_byte_en <= '0';
			end if;  
		end if;
		
	end process;
	
	
	p3: process(clk, PS2_byte_en, rstn) 
	
	begin
	
		if rstn = '0' then
				scancode <= (others => '1');		--insert reset values ) then 
		elsif rising_edge(clk) then
			set_eni <= '0';
			if PS2_byte_en = '1' then
				if PS2_byte = "11100000" then
					E0 <= '1';
				elsif PS2_byte = "11110000" then
					F0 <= '1';
				else
					set_eni <= not(F0);
					scancode <= F0 & E0 & PS2_byte;
					F0 <= '0';
					E0 <= '0';
				end if;
			end if;
		end if;
		
	end process;
	
	
	set_en <= set_eni;
	-- output the last byte of the scan code:
	
	-- recode the scancode shiftreg here
	set_codei <=   
		"0000" when scancode(8 downto 0) = "001111001" else -- vol+ 		KP+
 		"0001" when scancode(8 downto 0) = "001111011" else -- vol-			KP-
		"0010" when scancode(8 downto 0) = "101101011" else -- bal+			Arrow L
		"0011" when scancode(8 downto 0) = "101110100" else -- bal-			Arrow R
		"0100" when scancode(8 downto 0) = "000111010" else -- mute			m
		"0101" when scancode(8 downto 0) = "101110101" else -- echo+		Arrow U
		"0110" when scancode(8 downto 0) = "101110010" else -- echo-		Arrow D
		"1100" when scancode(8 downto 0) = "000101101" else -- graphics 	r
		"1010" when scancode(8 downto 0) = "000110100" else -- graphics	g
		"1001" when scancode(8 downto 0) = "000110010" else -- graphics	b
		"1000" when scancode(8 downto 0) = "000011101" else -- graphics	w	
		"1011" when scancode(8 downto 0) = "001110011" else -- echo mute	NUM 5
		"1101" when scancode(8 downto 0) = "001110101" else -- echo vol +	NUM 8
		"1110" when scancode(8 downto 0) = "001110010" else -- echo vol - NUM 2
		"0111";     													 -- currently unsused, please remember!	
		
	
	set_code <= set_codei;
	
	
	
end architecture;






