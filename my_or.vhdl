library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


entity my_or is 
	port(a,b : in std_logic;
			z : out std_logic
	);
end entity;

architecture arch of my_or is
begin
z <= a or b;

end architecture;